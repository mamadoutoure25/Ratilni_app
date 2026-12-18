import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import '../../controllers/app_provider.dart';
import '../../core/api_client.dart';
import '../../core/theme.dart';
import '../../models/surah_model.dart';
import '../../services/hifz_service.dart';
import '../widgets/glass_box.dart';
import '../widgets/modern_cards.dart';
import '../../utils/l10n/app_localizations.dart';

enum _MaskMode { visible, hint, hidden }

class SurahLearningScreen extends StatefulWidget {
  final int? initialSurahId;

  const SurahLearningScreen({super.key, this.initialSurahId});

  @override
  State<SurahLearningScreen> createState() => _SurahLearningScreenState();
}

class _SurahLearningScreenState extends State<SurahLearningScreen> {
  static const _langs = [
    ('fr', 'FR'),
    ('en', 'EN'),
    ('es', 'ES'),
    ('ar', 'AR'),
  ];

  final ApiClient _api = ApiClient();
  final HifzService _hifz = HifzService.instance;
  final Random _rng = Random();
  final AudioPlayer _versePlayer = AudioPlayer();
  StreamSubscription<PlayerState>? _playerSub;

  int _selectedTab = 0;
  late int _surahId;
  String _lang = 'fr';
  int _verseIndex = 0;
  bool _isLoading = true;
  String? _error;

  Map<String, dynamic> _chapterData = const {};
  List<Map<String, dynamic>> _verses = [];
  List<String> _verseAudios = [];
  bool _isVersePlaying = false;
  bool _isVerseLoading = false;

  // Memorization controls
  _MaskMode _maskMode = _MaskMode.visible;
  bool _useSimpleArabic = false;
  bool _showPhonetic = true;
  bool _showFrench = true;
  bool _showInlineTafsir = false;
  int _repeatTarget = 3;
  int _repeatCount = 0;

  // Random Jaloot verse challenge state
  Map<String, dynamic>? _randomVerse;
  bool _loadingRandom = false;

  // Quiz state
  int _quizScore = 0;
  int _quizTotal = 0;
  int _quizQuestionIndex = 0;
  List<int> _quizOptionIndices = [];
  int? _selectedOption;
  bool _quizTypeNextVerse = false;

  @override
  void initState() {
    super.initState();
    final provider = context.read<AppProvider>();
    _surahId = widget.initialSurahId ?? provider.currentSurah?.id ?? 1;
    _playerSub = _versePlayer.playerStateStream.listen((state) async {
      if (!mounted) return;
      final playing = state.playing &&
          state.processingState != ProcessingState.completed;
      final loading = state.processingState == ProcessingState.loading ||
          state.processingState == ProcessingState.buffering;

      if (state.processingState == ProcessingState.completed && _isVersePlaying) {
        final nextCount = _repeatCount + 1;
        setState(() {
          _repeatCount = nextCount;
          _isVersePlaying = false;
          _isVerseLoading = false;
        });
        if (nextCount < _repeatTarget) {
          await _versePlayer.seek(Duration.zero);
          await _versePlayer.play();
        }
        return;
      }

      if (_isVersePlaying || _isVerseLoading) {
        setState(() {
          _isVersePlaying = playing;
          _isVerseLoading = loading;
        });
      }
    });
    _init();
  }

  @override
  void dispose() {
    _playerSub?.cancel();
    _versePlayer.dispose();
    super.dispose();
  }

  Future<void> _init() async {
    await _hifz.load();
    await _loadSurah();
  }

  Future<void> _loadSurah({int initialVerseIndex = 0}) async {
    await _versePlayer.stop();
    setState(() {
      _isLoading = true;
      _error = null;
      _isVersePlaying = false;
      _isVerseLoading = false;
    });
    try {
      final results = await Future.wait([
        _api.getSurahHifzData(_surahId, lang: _lang),
        _api.getSurahVerseAudios(_surahId).catchError((_) => <String>[]),
      ]);
      final data = results[0] as Map<String, dynamic>;
      final audios = results[1] as List<String>;
      final verses = (data['verses'] as List).cast<Map<String, dynamic>>();
      if (!mounted) return;
      setState(() {
        _chapterData = data;
        _verses = verses;
        _verseAudios = audios;
        _verseIndex = initialVerseIndex.clamp(0, max(0, verses.length - 1));
        _repeatCount = 0;
        _isLoading = false;
      });
      _generateQuizQuestion();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = AppLocalizations.of(context)!.versesLoadError;
        _isLoading = false;
      });
    }
  }

  Future<File?> _getOrDownloadVerseAudio(int surahId, int verseNum, String url) async {
    try {
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/hifz_${surahId}_$verseNum.mp3');
      if (await file.exists() && await file.length() > 500) {
        return file;
      }
      final res = await http.get(Uri.parse(url));
      if (res.statusCode == 200 && res.bodyBytes.length > 500) {
        await file.writeAsBytes(res.bodyBytes);
        return file;
      }
    } catch (e) {
      debugPrint('Verse download error: $e');
    }
    return null;
  }

  Future<void> _toggleVerseAudio(AppProvider provider) async {
    if (_isVersePlaying) {
      await _versePlayer.pause();
      if (provider.audioService.player.playing) {
        await provider.audioService.player.pause();
      }
      setState(() => _isVersePlaying = false);
      return;
    }

    // Met en pause le lecteur de sourates sans modifier sa playlist
    if (provider.audioService.player.playing) {
      await provider.audioService.player.pause();
    }

    if (_verseIndex < _verseAudios.length &&
        _verseAudios[_verseIndex].isNotEmpty) {
      final url = _verseAudios[_verseIndex];
      final verseNum = _verseIndex + 1;
      final loc = AppLocalizations.of(context)!;
      final tag = MediaItem(
        id: 'hifz_${_surahId}_$verseNum',
        album: loc.hifzScreenTitle,
        title: loc.surahVerseLabel(_surahName(provider, _surahId), verseNum),
        artist: 'Mishary Alafasy',
      );

      setState(() {
        _isVerseLoading = true;
        _isVersePlaying = true;
        if (_repeatCount >= _repeatTarget) _repeatCount = 0;
      });

      final localFile = await _getOrDownloadVerseAudio(_surahId, verseNum, url);
      final AudioSource source = localFile != null
          ? AudioSource.file(localFile.path, tag: tag)
          : AudioSource.uri(Uri.parse(url), tag: tag);

      try {
        await _versePlayer.setAudioSource(source);
        await _versePlayer.play();
        return;
      } catch (e) {
        debugPrint('Secondary verse player error: $e');
        // Repli sur le lecteur principal (nécessaire sur iOS si just_audio_background bloque la 2e instance)
        try {
          await provider.audioService.player.setAudioSource(source);
          await provider.audioService.player.play();
          if (mounted) setState(() => _isVerseLoading = false);
          return;
        } catch (e2) {
          debugPrint('Fallback player error: $e2');
        }
      }

      if (mounted) {
        setState(() {
          _isVerseLoading = false;
          _isVersePlaying = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(AppLocalizations.of(context)!.verseAudioError)),
        );
      }
    }
  }

  Future<void> _loadRandomChallenge() async {
    setState(() => _loadingRandom = true);
    try {
      final res = await _api.getJalootRandomVerse(lang: _lang);
      if (!mounted) return;
      setState(() {
        _randomVerse = res;
        _loadingRandom = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loadingRandom = false);
    }
  }

  String _surahName(AppProvider provider, int id) {
    if (provider.surahs.isNotEmpty) {
      final match = provider.surahs.where((s) => s.id == id);
      if (match.isNotEmpty) return match.first.name;
    }
    final translit = (_chapterData['nameTranslit'] ?? '').toString();
    if (id == _surahId && translit.isNotEmpty) return translit;
    return AppLocalizations.of(context)!.surahNumberLabel('$id');
  }

  void _generateQuizQuestion() {
    if (_verses.length < 4) {
      setState(() {
        _quizOptionIndices = [];
        _selectedOption = null;
      });
      return;
    }

    final hasTranslations =
        _verses.any((v) => (v['fr'] as String? ?? '').trim().isNotEmpty);
    final useNextVerse =
        !hasTranslations || (_verses.length >= 5 && _rng.nextBool());
    final maxIdx = useNextVerse ? _verses.length - 2 : _verses.length - 1;
    final qIdx = _rng.nextInt(maxIdx + 1);
    final correctIdx = useNextVerse ? qIdx + 1 : qIdx;

    final options = <int>{correctIdx};
    while (options.length < 4) {
      options.add(_rng.nextInt(_verses.length));
    }
    final shuffled = options.toList()..shuffle(_rng);

    setState(() {
      _quizTypeNextVerse = useNextVerse;
      _quizQuestionIndex = qIdx;
      _quizOptionIndices = shuffled;
      _selectedOption = null;
    });
  }

  String _maskedArabic(String text) {
    if (_maskMode == _MaskMode.visible) return text;
    if (_maskMode == _MaskMode.hidden) return '•••• •••• ••••';
    final words = text.trim().split(RegExp(r'\s+'));
    if (words.length <= 2) return text;
    final visible = words.take(2).join(' ');
    final hidden = List.filled(words.length - 2, '•••').join(' ');
    return '$visible $hidden';
  }

  void _openSurahPicker(AppProvider provider) {
    final colors = context.appColors;
    final surahs = provider.surahs;
    if (surahs.isEmpty) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: colors.surfaceElevated,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        String filter = '';
        return StatefulBuilder(
          builder: (context, setModalState) {
            final q = filter.trim().toLowerCase();
            final filtered = surahs.where((s) {
              return s.name.toLowerCase().contains(q) || s.id.toString() == q;
            }).toList();

            return DraggableScrollableSheet(
              initialChildSize: 0.78,
              minChildSize: 0.5,
              maxChildSize: 0.92,
              expand: false,
              builder: (_, controller) => Column(
                children: [
                  const SizedBox(height: 12),
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: colors.textSecondary.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
                    child: TextField(
                      onChanged: (v) => setModalState(() => filter = v),
                      style: TextStyle(color: colors.textPrimary),
                      decoration: InputDecoration(
                        prefixIcon: Icon(LucideIcons.search,
                            color: colors.goldAccent, size: 18),
                        hintText: AppLocalizations.of(context)!.searchSurahEllipsis,
                        hintStyle: TextStyle(color: colors.textSecondary),
                        filled: true,
                        fillColor: colors.cardColor,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: colors.borderSubtle),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: colors.borderSubtle),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      controller: controller,
                      itemCount: filtered.length,
                      itemBuilder: (_, index) {
                        final Surah s = filtered[index];
                        final selected = s.id == _surahId;
                        final memCount = _hifz.memorizedCountForSurah(s.id);
                        return ListTile(
                          leading: CircleAvatar(
                            radius: 17,
                            backgroundColor: selected
                                ? colors.goldAccent
                                : colors.cardColorLight,
                            child: Text(
                              '${s.id}',
                              style: TextStyle(
                                color: selected
                                    ? colors.background
                                    : colors.goldAccent,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          title: Text(
                            s.name,
                            style: TextStyle(
                              color: selected
                                  ? colors.goldAccent
                                  : colors.textPrimary,
                              fontWeight: selected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          ),
                          trailing: memCount > 0
                              ? Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: colors.emeraldAccent
                                        .withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    '$memCount mém.',
                                    style: TextStyle(
                                      color: colors.emeraldAccent,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                )
                              : null,
                          onTap: () {
                            Navigator.pop(context);
                            if (s.id != _surahId) {
                              setState(() => _surahId = s.id);
                              _loadSurah();
                            }
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      body: AmbientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              _buildHeader(context, provider),
              _buildTabBar(context),
              Expanded(
                child: _isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                          color: colors.goldAccent,
                        ),
                      )
                    : _error != null
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    _error!,
                                    textAlign: TextAlign.center,
                                    style:
                                        TextStyle(color: colors.textSecondary),
                                  ),
                                  const SizedBox(height: 12),
                                  TextButton(
                                    onPressed: _loadSurah,
                                    child: Text(
                                      AppLocalizations.of(context)!.retryLabel,
                                      style:
                                          TextStyle(color: colors.goldAccent),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : IndexedStack(
                            index: _selectedTab,
                            children: [
                              _buildMemorizeTab(context, provider),
                              _buildQuizTab(context),
                              _buildReviewsTab(context, provider),
                            ],
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppProvider provider) {
    final colors = context.appColors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 12, 20, 0),
      child: Row(
        children: [
          IconButton(
            icon: Icon(LucideIcons.chevronLeft, color: colors.textPrimary),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Text(
              AppLocalizations.of(context)!.hifzScreenTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.cormorantGaramond(
                fontSize: 25,
                fontWeight: FontWeight.w700,
                color: colors.goldAccent,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            flex: 0,
            child: GestureDetector(
              onTap: () => _openSurahPicker(provider),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 165),
                padding:
                    const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                decoration: BoxDecoration(
                  color: colors.cardColor,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: colors.goldBorder),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        '${_surahId.toString().padLeft(2, '0')} · ${_surahName(provider, _surahId)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: colors.textPrimary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      LucideIcons.chevronDown,
                      color: colors.goldAccent,
                      size: 14,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final tabs = [loc.hifzTabMemorize, loc.hifzTabQuiz, loc.hifzTabReviews];
    final colors = context.appColors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: colors.surfaceElevated,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.borderSubtle),
        ),
        child: Row(
          children: List.generate(tabs.length, (i) {
            final selected = _selectedTab == i;
            return Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => setState(() => _selectedTab = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  decoration: BoxDecoration(
                    gradient: selected ? colors.goldGradient : null,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    tabs[i],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      color:
                          selected ? colors.background : colors.textSecondary,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  // ───────────────────────── TAB 1 : MÉMORISER ─────────────────────────

  Widget _buildMemorizeTab(BuildContext context, AppProvider provider) {
    if (_verses.isEmpty) return const SizedBox.shrink();
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final verse = _verses[_verseIndex];
    final verseNum = verse['verseNumber'] as int;
    final juz = verse['juz'] as int;
    final page = verse['page'] as int;
    final line = verse['line'];
    final recitation = verse['recitation'] as String?;
    final hasSajda = verse['hasSajda'] as bool? ?? false;
    final sajdaObligatory = verse['sajdaObligatory'] as bool? ?? false;
    final arFull = verse['ar'] as String? ?? '';
    final arSimple = verse['arSimple'] as String? ?? '';
    final phonetic = verse['ph'] as String? ?? '';
    final tafsirs = (verse['tafsirs'] as List?) ?? const [];

    final isMem = _hifz.isMemorized(_surahId, verseNum);
    final memCount = _hifz.memorizedCountForSurah(_surahId);
    final progress = _verses.isNotEmpty ? memCount / _verses.length : 0.0;

    final nameAr = (_chapterData['nameAr'] ?? '').toString();
    final nameTranslit = (_chapterData['nameTranslit'] ?? '').toString();
    final revOrder = _chapterData['revelationOrder'];
    final pagesStart = _chapterData['pagesStart'];
    final pagesEnd = _chapterData['pagesEnd'];
    final prostrationsCount = _chapterData['prostrationsCount'] as int? ?? 0;

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 32),
      children: [
        // Surah metadata & progress card
        SurfaceCard(
          borderRadius: 20,
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(LucideIcons.award, color: colors.goldAccent, size: 17),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      loc.memorizedProgressCount(memCount, _verses.length),
                      style: TextStyle(
                        color: colors.textPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 13.5,
                      ),
                    ),
                  ),
                  if (nameAr.isNotEmpty) ...[
                    Text(
                      nameAr,
                      textDirection: TextDirection.rtl,
                      style: GoogleFonts.amiri(
                        color: colors.goldAccent,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    '${(progress * 100).round()}%',
                    style: TextStyle(
                      color: colors.goldAccent,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  backgroundColor: colors.borderSubtle,
                  valueColor:
                      AlwaysStoppedAnimation<Color>(colors.emeraldAccent),
                ),
              ),
              if (nameTranslit.isNotEmpty || pagesStart != null) ...[
                const SizedBox(height: 10),
                Text(
                  [
                    if (nameTranslit.isNotEmpty) nameTranslit,
                    if (pagesStart != null && pagesEnd != null)
                      loc.pagesRangeLabel('$pagesStart', '$pagesEnd'),
                    if (revOrder != null) loc.revelationOrderLabel('$revOrder'),
                    if (prostrationsCount > 0) '$prostrationsCount Sajdah',
                  ].join(' · '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: colors.textSecondary,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Masking mode selector + language/simplified toggles
        Row(
          children: [
            _maskChip(loc.maskVisible, _MaskMode.visible),
            const SizedBox(width: 6),
            _maskChip(loc.maskHints, _MaskMode.hint),
            const SizedBox(width: 6),
            _maskChip(loc.maskHidden, _MaskMode.hidden),
            const Spacer(),
            if (arSimple.isNotEmpty) ...[
              _toggleChip(
                loc.simpleArabicLabel,
                _useSimpleArabic,
                () => setState(() => _useSimpleArabic = !_useSimpleArabic),
              ),
              const SizedBox(width: 6),
            ],
            PopupMenuButton<String>(
              tooltip: loc.translationLangTooltip,
              color: colors.surfaceElevated,
              onSelected: (code) {
                if (code == 'hide') {
                  setState(() => _showFrench = !_showFrench);
                } else if (code != _lang) {
                  setState(() {
                    _lang = code;
                    _showFrench = true;
                  });
                  _loadSurah(initialVerseIndex: _verseIndex);
                }
              },
              itemBuilder: (_) => [
                ..._langs.map(
                  (l) => PopupMenuItem<String>(
                    value: l.$1,
                    child: Text(
                      l.$2,
                      style: TextStyle(
                        color: _lang == l.$1
                            ? colors.goldAccent
                            : colors.textPrimary,
                        fontWeight:
                            _lang == l.$1 ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const PopupMenuDivider(),
                PopupMenuItem<String>(
                  value: 'hide',
                  child: Text(
                    _showFrench ? loc.hideTranslation : loc.showTranslation,
                    style: TextStyle(color: colors.textSecondary, fontSize: 13),
                  ),
                ),
              ],
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: _showFrench
                      ? colors.goldAccent.withValues(alpha: 0.14)
                      : colors.cardColor,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color:
                        _showFrench ? colors.goldBorder : colors.borderSubtle,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(LucideIcons.globe,
                        color: _showFrench
                            ? colors.goldAccent
                            : colors.textSecondary,
                        size: 12),
                    const SizedBox(width: 4),
                    Text(
                      _showFrench ? _lang.toUpperCase() : 'OFF',
                      style: TextStyle(
                        color: _showFrench
                            ? colors.goldAccent
                            : colors.textSecondary,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // Main interactive verse card
        SurfaceCard(
          borderRadius: 26,
          highlighted: isMem,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                spacing: 6,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: colors.goldAccent.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      loc.verseIndexOfTotal(verseNum, _verses.length),
                      style: TextStyle(
                        color: colors.goldAccent,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: colors.surfaceElevated,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: colors.borderSubtle),
                    ),
                    child: Text(
                      line != null
                          ? 'Juz $juz · p.$page · L.$line'
                          : 'Juz $juz · p.$page',
                      style: TextStyle(
                        color: colors.textSecondary,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (recitation != null && recitation.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: colors.surfaceElevated,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: colors.borderSubtle),
                      ),
                      child: Text(
                        recitation,
                        style: TextStyle(
                          color: colors.goldAccent,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  if (hasSajda)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: (sajdaObligatory
                                ? Colors.amber
                                : colors.emeraldAccent)
                            .withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        sajdaObligatory
                            ? loc.sajdahObligatory
                            : loc.sajdahRecommended,
                        style: TextStyle(
                          color: sajdaObligatory
                              ? Colors.amber
                              : colors.emeraldAccent,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                _maskedArabic(
                    _useSimpleArabic && arSimple.isNotEmpty ? arSimple : arFull),
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center,
                style: GoogleFonts.amiri(
                  color: colors.goldAccent,
                  fontSize: 28,
                  height: 1.75,
                ),
              ),
              if (_showPhonetic &&
                  phonetic.isNotEmpty &&
                  _maskMode != _MaskMode.hidden) ...[
                const SizedBox(height: 14),
                Text(
                  phonetic,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.cormorantGaramond(
                    color: colors.textPrimary,
                    fontSize: 19,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w600,
                    height: 1.35,
                  ),
                ),
              ],
              if (_showFrench && _maskMode != _MaskMode.hidden) ...[
                const SizedBox(height: 12),
                Text(
                  verse['fr'] as String? ?? '',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: colors.textSecondary,
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
              ],
              const SizedBox(height: 20),
              if (tafsirs.isNotEmpty) ...[
                GestureDetector(
                  onTap: () =>
                      setState(() => _showInlineTafsir = !_showInlineTafsir),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: colors.emeraldAccent.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: colors.emeraldAccent.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(LucideIcons.bookOpenText,
                            color: colors.emeraldAccent, size: 15),
                        const SizedBox(width: 8),
                        Text(
                          _showInlineTafsir
                              ? loc.hideTafsir
                              : loc.showTafsirCount(tafsirs.length),
                          style: TextStyle(
                            color: colors.emeraldAccent,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (_showInlineTafsir) ...[
                  const SizedBox(height: 12),
                  ...tafsirs.map((t) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: colors.surfaceElevated,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: colors.borderSubtle),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                (t['title'] ?? t['book_name'] ?? 'Tafsir')
                                    .toString(),
                                style: TextStyle(
                                  color: colors.goldAccent,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                (t['text'] ?? '').toString(),
                                style: TextStyle(
                                  color: colors.textSecondary,
                                  fontSize: 13,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )),
                ],
                const SizedBox(height: 14),
              ],
              // Audio & Repetition counter
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _toggleVerseAudio(provider),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 11),
                        decoration: BoxDecoration(
                          gradient:
                              _isVersePlaying ? colors.goldGradient : null,
                          color:
                              _isVersePlaying ? null : colors.surfaceElevated,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: _isVersePlaying
                                ? Colors.transparent
                                : colors.borderSubtle,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (_isVerseLoading)
                              SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: _isVersePlaying
                                      ? colors.background
                                      : colors.goldAccent,
                                ),
                              )
                            else
                              Icon(
                                _isVersePlaying
                                    ? LucideIcons.pause
                                    : LucideIcons.volume2,
                                color: _isVersePlaying
                                    ? colors.background
                                    : colors.goldAccent,
                                size: 17,
                              ),
                            const SizedBox(width: 8),
                            Text(
                              _isVersePlaying ? loc.pauseLabel : loc.listen,
                              style: TextStyle(
                                color: _isVersePlaying
                                    ? colors.background
                                    : colors.textPrimary,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          if (_repeatCount >= _repeatTarget) {
                            _repeatCount = 0;
                          } else {
                            _repeatCount++;
                          }
                        });
                      },
                      onLongPress: () {
                        setState(() {
                          _repeatTarget =
                              _repeatTarget == 3 ? 5 : (_repeatTarget == 5 ? 10 : 3);
                          _repeatCount = 0;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 11),
                        decoration: BoxDecoration(
                          color: _repeatCount >= _repeatTarget
                              ? colors.emeraldAccent.withValues(alpha: 0.14)
                              : colors.surfaceElevated,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: _repeatCount >= _repeatTarget
                                ? colors.emeraldAccent
                                : colors.borderSubtle,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              LucideIcons.repeat,
                              color: _repeatCount >= _repeatTarget
                                  ? colors.emeraldAccent
                                  : colors.goldAccent,
                              size: 16,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              loc.repeatProgress(_repeatCount, _repeatTarget),
                              style: TextStyle(
                                color: _repeatCount >= _repeatTarget
                                    ? colors.emeraldAccent
                                    : colors.textPrimary,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // SRS actions + Prev / Next
        Row(
          children: [
            IconButton(
              onPressed: _verseIndex > 0
                  ? () {
                      _versePlayer.stop();
                      setState(() {
                        _verseIndex--;
                        _repeatCount = 0;
                        _isVersePlaying = false;
                      });
                    }
                  : null,
              icon: Icon(
                LucideIcons.chevronLeft,
                color: _verseIndex > 0
                    ? colors.textPrimary
                    : colors.textSecondary.withValues(alpha: 0.3),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () async {
                  await _hifz.markNeedsReview(_surahId, verseNum);
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text(loc.scheduledReview12h)),
                  );
                  setState(() {});
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  decoration: BoxDecoration(
                    color: colors.cardColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: colors.borderSubtle),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    loc.needsReviewLabel,
                    style: TextStyle(
                      color: colors.textSecondary,
                      fontWeight: FontWeight.w600,
                      fontSize: 13.5,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: GestureDetector(
                onTap: () async {
                  await _hifz.markMemorized(_surahId, verseNum);
                  if (!mounted) return;
                  setState(() {
                    if (_verseIndex < _verses.length - 1) {
                      _verseIndex++;
                      _repeatCount = 0;
                    }
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  decoration: BoxDecoration(
                    gradient: colors.goldGradient,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(LucideIcons.check,
                          color: colors.background, size: 17),
                      const SizedBox(width: 6),
                      Text(
                        isMem ? loc.reviewedLabel : loc.memorizedLabel,
                        style: TextStyle(
                          color: colors.background,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            IconButton(
              onPressed: _verseIndex < _verses.length - 1
                  ? () {
                      _versePlayer.stop();
                      setState(() {
                        _verseIndex++;
                        _repeatCount = 0;
                        _isVersePlaying = false;
                      });
                    }
                  : null,
              icon: Icon(
                LucideIcons.chevronRight,
                color: _verseIndex < _verses.length - 1
                    ? colors.textPrimary
                    : colors.textSecondary.withValues(alpha: 0.3),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _toggleChip(String label, bool active, VoidCallback onTap) {
    final colors = context.appColors;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: active
              ? colors.goldAccent.withValues(alpha: 0.14)
              : colors.cardColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: active ? colors.goldBorder : colors.borderSubtle,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? colors.goldAccent : colors.textSecondary,
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _maskChip(String label, _MaskMode mode) {
    final colors = context.appColors;
    final selected = _maskMode == mode;
    return GestureDetector(
      onTap: () => setState(() => _maskMode = mode),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: selected
              ? colors.emeraldAccent.withValues(alpha: 0.14)
              : colors.cardColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? colors.emeraldAccent : colors.borderSubtle,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? colors.emeraldAccent : colors.textSecondary,
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  // ───────────────────────── TAB 2 : QUIZ ─────────────────────────

  Widget _buildQuizTab(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    if (_verses.length < 4 || _quizOptionIndices.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            loc.quizMinVersesMsg,
            textAlign: TextAlign.center,
            style: TextStyle(color: colors.textSecondary),
          ),
        ),
      );
    }

    final questionVerse = _verses[_quizQuestionIndex];
    final correctIdx =
        _quizTypeNextVerse ? _quizQuestionIndex + 1 : _quizQuestionIndex;

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 32),
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: colors.goldAccent.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                loc.quizScoreLabel(_quizScore, _quizTotal),
                style: TextStyle(
                  color: colors.goldAccent,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: _generateQuizQuestion,
              icon: Icon(LucideIcons.shuffle,
                  color: colors.goldAccent, size: 15),
              label: Text(
                loc.anotherQuestionLabel,
                style: TextStyle(color: colors.goldAccent, fontSize: 13),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SurfaceCard(
          borderRadius: 24,
          highlighted: true,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                _quizTypeNextVerse
                    ? loc.quizPromptNextVerse
                    : loc.quizPromptTranslation,
                style: TextStyle(
                  color: colors.emeraldAccent,
                  fontSize: 11,
                  letterSpacing: 1.1,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                questionVerse['ar'] as String,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center,
                style: GoogleFonts.amiri(
                  color: colors.goldAccent,
                  fontSize: 25,
                  height: 1.7,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                loc.verseNumberLabel(questionVerse['verseNumber'] as int),
                textAlign: TextAlign.center,
                style: TextStyle(color: colors.textSecondary, fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ..._quizOptionIndices.map((optIdx) {
          final optVerse = _verses[optIdx];
          final isAnswered = _selectedOption != null;
          final isSelected = _selectedOption == optIdx;
          final isCorrect = optIdx == correctIdx;

          Color borderColor = colors.borderSubtle;
          Color? bgColor;
          if (isAnswered) {
            if (isCorrect) {
              borderColor = colors.emeraldAccent;
              bgColor = colors.emeraldAccent.withValues(alpha: 0.12);
            } else if (isSelected) {
              borderColor = Colors.redAccent;
              bgColor = Colors.redAccent.withValues(alpha: 0.12);
            }
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SurfaceCard(
              borderRadius: 18,
              borderColor: borderColor,
              padding: const EdgeInsets.all(14),
              onTap: isAnswered
                  ? null
                  : () {
                      setState(() {
                        _selectedOption = optIdx;
                        _quizTotal++;
                        if (optIdx == correctIdx) _quizScore++;
                      });
                    },
              child: Container(
                color: bgColor,
                child: _quizTypeNextVerse
                    ? Text(
                        optVerse['ar'] as String,
                        textDirection: TextDirection.rtl,
                        textAlign: TextAlign.right,
                        style: GoogleFonts.amiri(
                          color: colors.textPrimary,
                          fontSize: 20,
                          height: 1.6,
                        ),
                      )
                    : Text(
                        optVerse['fr'] as String,
                        style: TextStyle(
                          color: colors.textPrimary,
                          fontSize: 13.5,
                          height: 1.45,
                        ),
                      ),
              ),
            ),
          );
        }),
        if (_selectedOption != null) ...[
          const SizedBox(height: 8),
          GestureDetector(
            onTap: _generateQuizQuestion,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                gradient: colors.goldGradient,
                borderRadius: BorderRadius.circular(18),
              ),
              alignment: Alignment.center,
              child: Text(
                loc.nextQuestionLabel,
                style: TextStyle(
                  color: colors.background,
                  fontWeight: FontWeight.w700,
                  fontSize: 14.5,
                ),
              ),
            ),
          ),
        ],
        if (ApiClient.hasJalootCredentials) ...[
          const SizedBox(height: 22),
          SurfaceCard(
            borderRadius: 22,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Icon(LucideIcons.sparkles,
                        color: colors.emeraldAccent, size: 16),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        loc.randomVerseTitle,
                        style: TextStyle(
                          color: colors.textPrimary,
                          fontWeight: FontWeight.w700,
                          fontSize: 14.5,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: _loadingRandom ? null : _loadRandomChallenge,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          gradient: colors.goldGradient,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _loadingRandom ? '...' : loc.drawVerseLabel,
                          style: TextStyle(
                            color: colors.background,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                if (_randomVerse != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    (_randomVerse!['verse']?['text'] ?? '').toString(),
                    style: TextStyle(
                      color: colors.textPrimary,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${loc.surahVerseLabel('${_randomVerse!['chapter']?['name'] ?? ''}', int.tryParse('${_randomVerse!['verse']?['number'] ?? 0}') ?? 0)} · Juz ${_randomVerse!['verse']?['juz'] ?? ''}',
                    style: TextStyle(
                      color: colors.goldAccent,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }

  // ───────────────────────── TAB 3 : RÉVISIONS (SRS) ─────────────────────────

  Widget _buildReviewsTab(BuildContext context, AppProvider provider) {
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final all = _hifz.allEntries;
    final due = _hifz.dueEntries;

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 32),
      children: [
        Row(
          children: [
            Expanded(
              child: SurfaceCard(
                borderRadius: 20,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${all.length}',
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                        color: colors.goldAccent,
                      ),
                    ),
                    Text(
                      loc.memorizedVersesStat,
                      style:
                          TextStyle(color: colors.textSecondary, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SurfaceCard(
                borderRadius: 20,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${due.length}',
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                        color: colors.emeraldAccent,
                      ),
                    ),
                    Text(
                      loc.toReviewTodayStat,
                      style:
                          TextStyle(color: colors.textSecondary, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        if (all.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 32),
            child: Center(
              child: Text(
                loc.reviewsEmptyHint,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: colors.textSecondary, fontSize: 13.5, height: 1.5),
              ),
            ),
          )
        else ...[
          Text(
            due.isNotEmpty ? loc.toReviewNowHeader : loc.memorizedVersesHeader,
            style: TextStyle(
              color: colors.goldAccent,
              fontSize: 11,
              letterSpacing: 1.1,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          ...(due.isNotEmpty ? due : all).map((entry) {
            final sName = _surahName(provider, entry.surahId);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SurfaceCard(
                borderRadius: 18,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                onTap: () {
                  setState(() {
                    _surahId = entry.surahId;
                    _selectedTab = 0;
                  });
                  _loadSurah(initialVerseIndex: entry.verseNumber - 1);
                },
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: colors.emeraldAccent.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${entry.verseNumber}',
                        style: TextStyle(
                          color: colors.emeraldAccent,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            loc.surahVerseLabel(sName, entry.verseNumber),
                            style: TextStyle(
                              color: colors.textPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: 14.5,
                            ),
                          ),
                          Text(
                            entry.isDue
                                ? loc.reviewDueLabel
                                : loc.srsLevelLabel(entry.level + 1),
                            style: TextStyle(
                              color: entry.isDue
                                  ? colors.goldAccent
                                  : colors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(LucideIcons.chevronRight,
                        color: colors.textSecondary, size: 18),
                  ],
                ),
              ),
            );
          }),
        ],
      ],
    );
  }
}
