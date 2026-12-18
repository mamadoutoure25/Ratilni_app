import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import '../../controllers/app_provider.dart';
import '../../core/api_client.dart';
import '../../core/theme.dart';
import '../../models/surah_model.dart';
import '../widgets/glass_box.dart';
import '../widgets/modern_cards.dart';
import '../../utils/l10n/app_localizations.dart';

class _TafsirEdition {
  final String slug;
  final String label;
  final bool isRtl;

  const _TafsirEdition({
    required this.slug,
    required this.label,
    this.isRtl = false,
  });
}

const _editions = [
  _TafsirEdition(slug: 'french-mokhtasar', label: 'Français'),
  _TafsirEdition(slug: 'ar-tafsir-muyassar', label: 'Arabe', isRtl: true),
  _TafsirEdition(slug: 'en-tafisr-ibn-kathir', label: 'Anglais'),
];

class TafsirScreen extends StatefulWidget {
  final int? initialSurahId;

  const TafsirScreen({super.key, this.initialSurahId});

  @override
  State<TafsirScreen> createState() => _TafsirScreenState();
}

class _TafsirScreenState extends State<TafsirScreen> {
  final ApiClient _api = ApiClient();
  final TextEditingController _searchController = TextEditingController();

  late int _surahId;
  int _editionIndex = 0;
  bool _isLoading = true;
  String? _error;
  String _query = '';

  List<Map<String, String>> _verses = [];
  Map<int, String> _tafsirMap = {};

  @override
  void initState() {
    super.initState();
    final provider = context.read<AppProvider>();
    _surahId = widget.initialSurahId ?? provider.currentSurah?.id ?? 1;
    _loadData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final edition = _editions[_editionIndex];
      final results = await Future.wait([
        _api.getSurahLyrics(_surahId),
        _api.getSurahTafsir(_surahId, editionSlug: edition.slug),
      ]);
      if (!mounted) return;
      setState(() {
        _verses = results[0] as List<Map<String, String>>;
        _tafsirMap = results[1] as Map<int, String>;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = AppLocalizations.of(context)!.tafsirLoadError;
        _isLoading = false;
      });
    }
  }

  Future<void> _loadTafsirOnly() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final edition = _editions[_editionIndex];
      final tafsir = await _api.getSurahTafsir(
        _surahId,
        editionSlug: edition.slug,
      );
      if (!mounted) return;
      setState(() {
        _tafsirMap = tafsir;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = AppLocalizations.of(context)!.tafsirEditionLoadError;
        _isLoading = false;
      });
    }
  }

  String _surahName(AppProvider provider) {
    final loc = AppLocalizations.of(context)!;
    if (provider.surahs.isEmpty) return loc.surahNumberLabel('$_surahId');
    final match = provider.surahs.where((s) => s.id == _surahId);
    return match.isNotEmpty ? match.first.name : loc.surahNumberLabel('$_surahId');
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
              return s.name.toLowerCase().contains(q) ||
                  s.id.toString() == q;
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
                          trailing: selected
                              ? Icon(LucideIcons.check,
                                  color: colors.goldAccent, size: 18)
                              : null,
                          onTap: () {
                            Navigator.pop(context);
                            if (s.id != _surahId) {
                              setState(() => _surahId = s.id);
                              _loadData();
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
    final loc = AppLocalizations.of(context)!;
    final provider = context.watch<AppProvider>();
    final colors = context.appColors;
    final edition = _editions[_editionIndex];
    final editionLabels = [
      loc.frenchLangLabel,
      loc.arabicLangLabel,
      loc.englishLangLabel,
    ];
    final q = _query.trim().toLowerCase();

    final visibleIndices = <int>[];
    for (int i = 0; i < _verses.length; i++) {
      final verseNum = i + 1;
      if (q.isEmpty) {
        visibleIndices.add(i);
      } else {
        final fr = (_verses[i]['fr'] ?? '').toLowerCase();
        final tafsir = (_tafsirMap[verseNum] ?? '').toLowerCase();
        if (verseNum.toString() == q ||
            fr.contains(q) ||
            tafsir.contains(q)) {
          visibleIndices.add(i);
        }
      }
    }

    return Scaffold(
      backgroundColor: colors.background,
      body: AmbientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 12, 20, 0),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(LucideIcons.chevronLeft,
                          color: colors.textPrimary),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Text(
                        loc.tafsirTitleShort,
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                          color: colors.goldAccent,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => _openSurahPicker(provider),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: colors.cardColor,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: colors.goldBorder),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${_surahId.toString().padLeft(2, '0')} · ${_surahName(provider)}',
                              style: TextStyle(
                                color: colors.textPrimary,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(
                              LucideIcons.chevronDown,
                              color: colors.goldAccent,
                              size: 15,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Edition selector
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: colors.surfaceElevated,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: colors.borderSubtle),
                  ),
                  child: Row(
                    children: List.generate(_editions.length, (i) {
                      final selected = _editionIndex == i;
                      return Expanded(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            if (_editionIndex != i) {
                              setState(() => _editionIndex = i);
                              _loadTafsirOnly();
                            }
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 9),
                            decoration: BoxDecoration(
                              gradient: selected ? colors.goldGradient : null,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              editionLabels[i],
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: selected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: selected
                                    ? colors.background
                                    : colors.textSecondary,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
              // Search bar
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                child: SurfaceCard(
                  borderRadius: 18,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                  child: Row(
                    children: [
                      Icon(LucideIcons.search,
                          color: colors.goldAccent, size: 18),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          onChanged: (v) => setState(() => _query = v),
                          style: TextStyle(
                              color: colors.textPrimary, fontSize: 14),
                          cursorColor: colors.goldAccent,
                          decoration: InputDecoration(
                            hintText: loc.verseSearchHint,
                            hintStyle: TextStyle(
                              color: colors.textSecondary.withValues(alpha: 0.8),
                              fontSize: 13.5,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      if (_query.isNotEmpty)
                        IconButton(
                          icon: Icon(LucideIcons.x,
                              color: colors.textSecondary, size: 17),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                        ),
                    ],
                  ),
                ),
              ),
              // Content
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
                                    onPressed: _loadData,
                                    child: Text(
                                      loc.retryLabel,
                                      style:
                                          TextStyle(color: colors.goldAccent),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : visibleIndices.isEmpty
                            ? Center(
                                child: Text(
                                  loc.noMatchingVerse,
                                  style: TextStyle(color: colors.textSecondary),
                                ),
                              )
                            : ListView.separated(
                                physics: const BouncingScrollPhysics(),
                                padding:
                                    const EdgeInsets.fromLTRB(20, 6, 20, 32),
                                itemCount: visibleIndices.length,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(height: 14),
                                itemBuilder: (context, idx) {
                                  final i = visibleIndices[idx];
                                  final verseNum = i + 1;
                                  final verse = _verses[i];
                                  final tafsirText = _tafsirMap[verseNum] ??
                                      loc.tafsirUnavailableForVerse;
                                  return _buildVerseTafsirCard(
                                    context,
                                    verseNum: verseNum,
                                    arabic: verse['ar'] ?? '',
                                    french: verse['fr'] ?? '',
                                    tafsir: tafsirText,
                                    isRtl: edition.isRtl,
                                  );
                                },
                              ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVerseTafsirCard(
    BuildContext context, {
    required int verseNum,
    required String arabic,
    required String french,
    required String tafsir,
    required bool isRtl,
  }) {
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    return SurfaceCard(
      borderRadius: 24,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: colors.goldAccent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: colors.goldAccent.withValues(alpha: 0.25),
                  ),
                ),
                child: Text(
                  loc.verseNumberLabel(verseNum),
                  style: TextStyle(
                    color: colors.goldAccent,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Spacer(),
              IconButton(
                visualDensity: VisualDensity.compact,
                tooltip: loc.copyTooltip,
                icon: Icon(
                  LucideIcons.copy,
                  size: 16,
                  color: colors.textSecondary,
                ),
                onPressed: () {
                  Clipboard.setData(
                    ClipboardData(
                      text:
                          '${loc.surahVerseLabel(loc.surahNumberLabel('$_surahId'), verseNum)}\n$arabic\n\n$french\n\n${loc.tafsirTitleShort} :\n$tafsir',
                    ),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(loc.verseAndTafsirCopiedSnack)),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            arabic,
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: GoogleFonts.amiri(
              color: colors.goldAccent,
              fontSize: 24,
              height: 1.7,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            french,
            style: TextStyle(
              color: colors.textSecondary,
              fontSize: 13.5,
              height: 1.5,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Divider(color: colors.borderSubtle, height: 1),
          ),
          Row(
            children: [
              Icon(LucideIcons.bookOpenText,
                  color: colors.emeraldAccent, size: 15),
              const SizedBox(width: 7),
              Text(
                loc.tafsirCapsHeader,
                style: TextStyle(
                  color: colors.emeraldAccent,
                  fontSize: 11,
                  letterSpacing: 1.1,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            tafsir,
            textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
            textAlign: isRtl ? TextAlign.right : TextAlign.left,
            style: isRtl
                ? GoogleFonts.amiri(
                    color: colors.textPrimary,
                    fontSize: 19,
                    height: 1.65,
                  )
                : TextStyle(
                    color: colors.textPrimary,
                    fontSize: 14.5,
                    height: 1.6,
                  ),
          ),
        ],
      ),
    );
  }
}
