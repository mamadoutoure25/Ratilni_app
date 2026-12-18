import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/theme.dart';
import '../../models/arabic_letter_model.dart';
import '../../services/alphabet_service.dart';
import '../../services/arabic_tts_service.dart';
import '../widgets/glass_box.dart';
import 'letter_detail_screen.dart';
import '../../utils/l10n/app_localizations.dart';


class ArabicLearningScreen extends StatefulWidget {
  final int initialTab;

  const ArabicLearningScreen({super.key, this.initialTab = 0});

  @override
  State<ArabicLearningScreen> createState() => _ArabicLearningScreenState();
}

class _ArabicLearningScreenState extends State<ArabicLearningScreen> {
  late int _selectedTab;
  List<ArabicLetter> _letters = [];
  bool _isLoading = true;
  bool _onlyNonConnectors = false;
  bool _slowSpeech = true;
  int _selectedLetterIndex = 1; // Ba by default for vowel exploration
  int _wordLevelFilter = 0; // 0 = Tous, 1 = Niveau 1, 2 = Niveau 2
  final Set<int> _revealedWords = {};
  String? _activeSpeech;

  // Interactive free builder state
  final List<String> _customSyllables = [];
  String _selectedVowelKey = 'fatha';

  @override
  void initState() {
    super.initState();
    _selectedTab = widget.initialTab;
    _loadData();
  }

  Future<void> _loadData() async {
    final letters = await AlphabetService.loadAlphabet();
    await ArabicTtsService.instance.init();
    if (!mounted) return;
    setState(() {
      _letters = letters;
      _isLoading = false;
    });
  }

  Future<void> _speak(String text) async {
    setState(() => _activeSpeech = text);
    await ArabicTtsService.instance.speak(text);
    if (mounted) {
      setState(() => _activeSpeech = null);
    }
  }

  Future<void> _toggleSpeed() async {
    setState(() => _slowSpeech = !_slowSpeech);
    await ArabicTtsService.instance.setSpeechRate(_slowSpeech ? 0.40 : 0.55);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      backgroundColor: colors.background,
      body: AmbientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              _buildHeader(),
              _buildTabBar(),
              Expanded(
                child: _isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                          color: colors.goldAccent,
                        ),
                      )
                    : IndexedStack(
                        index: _selectedTab,
                        children: [
                          _buildAlphabetTab(),
                          _buildVowelsTab(),
                          _buildAssemblyTab(),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final loc = AppLocalizations.of(context)!;

    final colors = context.appColors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
      child: Row(
        children: [
          GlassBox(
            borderRadius: 16,
            padding: const EdgeInsets.all(10),
            onTap: () => Navigator.pop(context),
            child: Icon(
              LucideIcons.arrowLeft,
              color: colors.textPrimary,
              size: 20,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  loc.learnToRead,
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 30,
                    height: 1.05,
                    fontWeight: FontWeight.w700,
                    color: colors.goldAccent,
                  ),
                ),
                Text(
                  loc.letters,
                  style: TextStyle(
                    color: colors.textSecondary,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
          ),
          GlassBox(
            borderRadius: 16,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            borderColor: colors.goldBorder,
            onTap: _toggleSpeed,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  LucideIcons.gauge,
                  color: colors.goldAccent,
                  size: 16,
                ),
                const SizedBox(width: 6),
                Text(
                  _slowSpeech ? loc.slow : loc.normal,
                  style: TextStyle(
                    color: colors.goldBright,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final tabs = [
      (LucideIcons.grid2x2, loc.alphabet),
      (LucideIcons.sparkles, loc.vowels),
      (LucideIcons.layers, loc.assembly),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: GlassBox(
        borderRadius: 20,
        padding: const EdgeInsets.all(4),
        child: Row(
          children: List.generate(tabs.length, (i) {
            final selected = _selectedTab == i;
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _selectedTab = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    gradient: selected ? colors.goldGradient : null,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        tabs[i].$1,
                        size: 15,
                        color: selected
                            ? colors.background
                            : colors.textSecondary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        tabs[i].$2,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: selected
                              ? colors.background
                              : colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  // ───────────────────────── ONGLET 1 : ALPHABET ─────────────────────────

  Widget _buildAlphabetTab() {
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final filtered = _onlyNonConnectors
        ? _letters.where((l) => l.nonConnector).toList()
        : _letters;

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _FilterChip(
                      label: loc.allLetters,
                      selected: !_onlyNonConnectors,
                      onTap: () => setState(() => _onlyNonConnectors = false),
                    ),
                    const SizedBox(width: 10),
                    _FilterChip(
                      label: loc.nonConnectors,
                      selected: _onlyNonConnectors,
                      onTap: () => setState(() => _onlyNonConnectors = true),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  _onlyNonConnectors
                      ? loc.nonConnectingLettersRule
                      : loc.tapLetterHint,
                  style: TextStyle(
                    color: colors.textSecondary,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.92,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final letter = filtered[index];
                final fullIndex =
                    _letters.indexWhere((element) => element.id == letter.id);
                return GlassBox(
                  borderRadius: 22,
                  padding: const EdgeInsets.all(10),
                  borderColor: letter.nonConnector
                      ? colors.goldBorder
                      : colors.borderSubtle,
                  onTap: () {
                    _speak(letter.forms.isolated);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LetterDetailScreen(
                          letters: _letters,
                          initialIndex: fullIndex >= 0 ? fullIndex : 0,
                        ),
                      ),
                    );
                  },
                  child: Stack(
                    children: [
                      if (letter.nonConnector)
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: colors.goldAccent,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      Positioned(
                        top: 0,
                        left: 0,
                        child: Text(
                          '${letter.id}',
                          style: TextStyle(
                            color: colors.textSecondary,
                            fontSize: 10.5,
                          ),
                        ),
                      ),
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              letter.forms.isolated,
                              style: GoogleFonts.amiri(
                                fontSize: 38,
                                height: 1.15,
                                color: colors.goldBright,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              letter.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: colors.textPrimary,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '[${letter.phonetic}]',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: colors.textSecondary,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
              childCount: filtered.length,
            ),
          ),
        ),
      ],
    );
  }

  // ───────────────────────── ONGLET 2 : VOYELLES ─────────────────────────

  Widget _buildVowelsTab() {
    final colors = context.appColors;
    final loc = AppLocalizations.of(context)!;
    if (_letters.isEmpty) return const SizedBox.shrink();
    final letter = _letters[_selectedLetterIndex];

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 36),
      children: [
        Text(
          loc.chooseLetterVowelsPrompt,
          style: TextStyle(color: colors.textSecondary, fontSize: 12.5),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 54,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: _letters.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final item = _letters[i];
              final selected = i == _selectedLetterIndex;
              return GestureDetector(
                onTap: () {
                  setState(() => _selectedLetterIndex = i);
                  _speak(item.forms.isolated);
                },
                child: Container(
                  width: 50,
                  decoration: BoxDecoration(
                    gradient: selected ? colors.goldGradient : null,
                    color: selected
                        ? null
                        : colors.cardColor.withValues(alpha: 0.72),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: selected
                          ? colors.goldBright
                          : colors.borderSubtle,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    item.forms.isolated,
                    style: GoogleFonts.amiri(
                      fontSize: 26,
                      color: selected
                          ? colors.background
                          : colors.textPrimary,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
        _buildVowelGroup(
          title: loc.shortVowelsTitle,
          subtitle: loc.shortVowelsSubtitle,
          items: [
            (letter.vowels.fatha, loc.fathaLabel, loc.fathaSound),
            (letter.vowels.kasra, loc.kasraLabel, loc.kasraSound),
            (letter.vowels.damma, loc.dammaLabel, loc.dammaSound),
            (letter.vowels.sukun, loc.sukunLabel, loc.sukunSound),
          ],
        ),
        const SizedBox(height: 18),
        _buildVowelGroup(
          title: loc.longVowelsTitle,
          subtitle: loc.longVowelsSubtitle,
          items: [
            (letter.madd.alif, loc.maddAlifLabel, loc.maddAlifSound),
            (letter.madd.ya, loc.maddYaLabel, loc.maddYaSound),
            (letter.madd.waw, loc.maddWawLabel, loc.maddWawSound),
          ],
        ),
        const SizedBox(height: 18),
        _buildVowelGroup(
          title: loc.tanweenTitle,
          subtitle: loc.tanweenSubtitle,
          items: [
            (letter.tanween.fathatan, loc.fathatanLabel, loc.fathatanSound),
            (letter.tanween.kasratan, loc.kasratanLabel, loc.kasratanSound),
            (letter.tanween.dammatan, loc.dammatanLabel, loc.dammatanSound),
          ],
        ),
        const SizedBox(height: 18),
        _buildVowelGroup(
          title: loc.shaddaTitle,
          subtitle: loc.shaddaSubtitle,
          items: [
            (letter.shadda.fatha, loc.shaddaFathaLabel, loc.shaddaFathaSound),
            (letter.shadda.kasra, loc.shaddaKasraLabel, loc.shaddaKasraSound),
            (letter.shadda.damma, loc.shaddaDammaLabel, loc.shaddaDammaSound),
          ],
        ),
      ],
    );
  }

  Widget _buildVowelGroup({
    required String title,
    required String subtitle,
    required List<(String, String, String)> items,
  }) {
    final colors = context.appColors;
    return GlassBox(
      borderRadius: 24,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: colors.goldAccent,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: TextStyle(
              color: colors.textSecondary,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: items.map((item) {
              final isSpeaking = _activeSpeech == item.$1;
              return GestureDetector(
                onTap: () => _speak(item.$1),
                child: Container(
                  width: (MediaQuery.of(context).size.width - 96) / 2,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: colors.surfaceElevated.withValues(alpha: 0.75),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: isSpeaking
                          ? colors.goldBright
                          : colors.borderSubtle,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: colors.goldAccent.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          item.$1,
                          textDirection: TextDirection.rtl,
                          style: GoogleFonts.amiri(
                            fontSize: 28,
                            height: 1.2,
                            color: colors.goldBright,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.$2,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: colors.textPrimary,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              item.$3,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: colors.textSecondary,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // ───────────────────────── ONGLET 3 : ASSEMBLAGE ─────────────────────────

  Widget _buildAssemblyTab() {
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final words = _wordLevelFilter == 0
        ? kReadingWords
        : kReadingWords.where((w) => w.level == _wordLevelFilter).toList();

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
      children: [
        _buildCustomAssembler(),
        const SizedBox(height: 22),
        Text(
          loc.progressiveWordsTitle,
          style: TextStyle(
            color: colors.goldAccent,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              _FilterChip(
                label: loc.allFilter,
                selected: _wordLevelFilter == 0,
                onTap: () => setState(() => _wordLevelFilter = 0),
              ),
              for (int lvl = 1; lvl <= 5; lvl++) ...[
                const SizedBox(width: 8),
                _FilterChip(
                  label: loc.levelLabel(lvl),
                  selected: _wordLevelFilter == lvl,
                  onTap: () => setState(() => _wordLevelFilter = lvl),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),
        ...List.generate(words.length, (i) {
          final word = words[i];
          final keyIndex = kReadingWords.indexOf(word);
          final isRevealed = _revealedWords.contains(keyIndex);

          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: GlassBox(
              borderRadius: 24,
              padding: const EdgeInsets.all(16),
              borderColor:
                  isRevealed ? colors.goldBorder : colors.borderSubtle,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: colors.goldAccent.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          loc.levelLabel(word.level),
                          style: TextStyle(
                            color: colors.goldAccent,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _speak(word.word),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            gradient: colors.goldGradient,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                LucideIcons.volume2,
                                size: 14,
                                color: colors.background,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                loc.listenWord,
                                style: TextStyle(
                                  color: colors.background,
                                  fontSize: 12,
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
                  Text(
                    loc.step1TapSyllables,
                    style: TextStyle(
                      color: colors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        for (int s = 0; s < word.syllables.length; s++) ...[
                          GestureDetector(
                            onTap: () => _speak(word.syllables[s]),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: colors.surfaceElevated,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: _activeSpeech == word.syllables[s]
                                      ? colors.goldBright
                                      : colors.borderSubtle,
                                ),
                              ),
                              child: Text(
                                word.syllables[s],
                                style: GoogleFonts.notoNaskhArabic(
                                  fontSize: 28,
                                  height: 1.6,
                                  color: colors.textPrimary,
                                ),
                              ),
                            ),
                          ),
                          if (s < word.syllables.length - 1)
                            Text(
                              '+',
                              style: TextStyle(
                                color: colors.goldAccent,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isRevealed) {
                          _revealedWords.remove(keyIndex);
                        } else {
                          _revealedWords.add(keyIndex);
                        }
                      });
                      if (!isRevealed) {
                        _speak(word.word);
                      }
                    },
                    child: Container(
                      width: double.infinity,
                      constraints: BoxConstraints(
                        minHeight: isRevealed ? 88 : 52,
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: isRevealed ? 18 : 14,
                      ),
                      decoration: BoxDecoration(
                        color: colors.cardColorLight.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: colors.goldBorder),
                      ),
                      child: isRevealed
                          ? (word.level >= 4 || word.word.length > 15)
                              ? Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Text(
                                      word.word,
                                      textAlign: TextAlign.right,
                                      textDirection: TextDirection.rtl,
                                      style: GoogleFonts.notoNaskhArabic(
                                        fontSize: 30,
                                        height: 1.75,
                                        color: colors.goldBright,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      word.transliteration,
                                      style: TextStyle(
                                        color: colors.goldAccent,
                                        fontSize: 14.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      word.translation,
                                      style: TextStyle(
                                        color: colors.textSecondary,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                )
                              : Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            word.transliteration,
                                            style: TextStyle(
                                              color: colors.goldAccent,
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            word.translation,
                                            style: TextStyle(
                                              color: colors.textSecondary,
                                              fontSize: 13,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Flexible(
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 6),
                                        child: Text(
                                          word.word,
                                          textDirection: TextDirection.rtl,
                                          style: GoogleFonts.notoNaskhArabic(
                                            fontSize: 34,
                                            height: 1.7,
                                            color: colors.goldBright,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  LucideIcons.eye,
                                  size: 16,
                                  color: colors.goldAccent,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  loc.step2AssembleWord,
                                  style: TextStyle(
                                    color: colors.goldBright,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13.5,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildCustomAssembler() {
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final assembled = _customSyllables.join();
    final vowelOptions = [
      ('fatha', loc.fathaLabel),
      ('kasra', loc.kasraLabel),
      ('damma', loc.dammaLabel),
      ('sukun', loc.sukunLabel),
    ];

    return GlassBox(
      borderRadius: 24,
      padding: const EdgeInsets.all(16),
      borderColor: colors.goldBorder,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(LucideIcons.wandSparkles,
                  color: colors.goldAccent, size: 18),
              const SizedBox(width: 8),
              Text(
                loc.freeAssemblerTitle,
                style: TextStyle(
                  color: colors.goldAccent,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            loc.freeAssemblerSubtitle,
            style: TextStyle(color: colors.textSecondary, fontSize: 12),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 82),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            decoration: BoxDecoration(
              color: colors.surfaceElevated,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: colors.borderSubtle),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (_customSyllables.isNotEmpty) ...[
                  IconButton(
                    onPressed: () => _speak(assembled),
                    icon: Icon(LucideIcons.volume2,
                        color: colors.goldAccent),
                    tooltip: loc.speakTooltip,
                  ),
                  IconButton(
                    onPressed: () => setState(() => _customSyllables.clear()),
                    icon: Icon(LucideIcons.trash2,
                        color: colors.textSecondary, size: 18),
                    tooltip: loc.clearTooltip,
                  ),
                ],
                Expanded(
                  child: Text(
                    assembled.isEmpty ? loc.tapLettersBelowHint : assembled,
                    textAlign: assembled.isEmpty ? TextAlign.center : TextAlign.right,
                    textDirection:
                        assembled.isEmpty ? TextDirection.ltr : TextDirection.rtl,
                    style: assembled.isEmpty
                        ? TextStyle(
                            color: colors.textSecondary,
                            fontSize: 13,
                          )
                        : GoogleFonts.notoNaskhArabic(
                            fontSize: 34,
                            height: 1.7,
                            color: colors.goldBright,
                          ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: vowelOptions.map((opt) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _FilterChip(
                    label: opt.$2,
                    selected: _selectedVowelKey == opt.$1,
                    onTap: () => setState(() => _selectedVowelKey = opt.$1),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 46,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _letters.length,
              separatorBuilder: (_, _) => const SizedBox(width: 6),
              itemBuilder: (_, i) {
                final l = _letters[i];
                final syllable = switch (_selectedVowelKey) {
                  'kasra' => l.vowels.kasra,
                  'damma' => l.vowels.damma,
                  'sukun' => l.vowels.sukun,
                  _ => l.vowels.fatha,
                };
                return GestureDetector(
                  onTap: () {
                    setState(() => _customSyllables.add(syllable));
                    _speak(syllable);
                  },
                  child: Container(
                    width: 46,
                    decoration: BoxDecoration(
                      color: colors.cardColorLight.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: colors.borderSubtle),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      syllable,
                      textDirection: TextDirection.rtl,
                      style: GoogleFonts.amiri(
                        fontSize: 24,
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          gradient: selected ? colors.goldGradient : null,
          color: selected ? null : colors.cardColor.withValues(alpha: 0.72),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? colors.goldBright : colors.borderSubtle,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: selected ? colors.background : colors.textPrimary,
          ),
        ),
      ),
    );
  }
}
