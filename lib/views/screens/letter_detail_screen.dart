import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/theme.dart';
import '../../models/arabic_letter_model.dart';
import '../../services/arabic_tts_service.dart';
import '../widgets/glass_box.dart';
import '../../utils/l10n/app_localizations.dart';

class LetterDetailScreen extends StatefulWidget {
  final List<ArabicLetter> letters;
  final int initialIndex;

  const LetterDetailScreen({
    super.key,
    required this.letters,
    required this.initialIndex,
  });

  @override
  State<LetterDetailScreen> createState() => _LetterDetailScreenState();
}

class _LetterDetailScreenState extends State<LetterDetailScreen> {
  late int _currentIndex;
  String? _activeSpeech;

  ArabicLetter get _letter => widget.letters[_currentIndex];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  Future<void> _speak(String text) async {
    setState(() => _activeSpeech = text);
    await ArabicTtsService.instance.speak(text);
    if (mounted) {
      setState(() => _activeSpeech = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final letter = _letter;
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      body: AmbientBackground(
        child: SafeArea(
          child: Column(
            children: [
              _buildTopBar(letter),
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  children: [
                    _buildHeroCard(letter),
                    const SizedBox(height: 22),
                    _buildSectionTitle(loc.letterDetailPositionsTitle),
                    const SizedBox(height: 10),
                    _buildPositionsGrid(letter),
                    const SizedBox(height: 22),
                    _buildSectionTitle(loc.shortVowelsShortTitle),
                    const SizedBox(height: 10),
                    _buildSyllableGrid([
                      _SyllableItem(
                        arabic: letter.vowels.fatha,
                        label: loc.fathaLabel,
                        hint: loc.fathaSound,
                      ),
                      _SyllableItem(
                        arabic: letter.vowels.kasra,
                        label: loc.kasraLabel,
                        hint: loc.kasraSound,
                      ),
                      _SyllableItem(
                        arabic: letter.vowels.damma,
                        label: loc.dammaLabel,
                        hint: loc.dammaSound,
                      ),
                      _SyllableItem(
                        arabic: letter.vowels.sukun,
                        label: loc.sukunLabel,
                        hint: loc.sukunSound,
                      ),
                    ]),
                    const SizedBox(height: 22),
                    _buildSectionTitle(loc.longVowelsShortTitle),
                    const SizedBox(height: 10),
                    _buildSyllableGrid([
                      _SyllableItem(
                        arabic: letter.madd.alif,
                        label: loc.maddAlifLabel,
                        hint: loc.maddAlifSound,
                      ),
                      _SyllableItem(
                        arabic: letter.madd.ya,
                        label: loc.maddYaLabel,
                        hint: loc.maddYaSound,
                      ),
                      _SyllableItem(
                        arabic: letter.madd.waw,
                        label: loc.maddWawLabel,
                        hint: loc.maddWawSound,
                      ),
                    ], crossAxisCount: 3),
                    const SizedBox(height: 22),
                    _buildSectionTitle(loc.tanweenTitle),
                    const SizedBox(height: 10),
                    _buildSyllableGrid([
                      _SyllableItem(
                        arabic: letter.tanween.fathatan,
                        label: loc.fathatanLabel,
                        hint: loc.fathatanSound,
                      ),
                      _SyllableItem(
                        arabic: letter.tanween.kasratan,
                        label: loc.kasratanLabel,
                        hint: loc.kasratanSound,
                      ),
                      _SyllableItem(
                        arabic: letter.tanween.dammatan,
                        label: loc.dammatanLabel,
                        hint: loc.dammatanSound,
                      ),
                    ], crossAxisCount: 3),
                    const SizedBox(height: 22),
                    _buildSectionTitle(loc.shaddaShortTitle),
                    const SizedBox(height: 10),
                    _buildSyllableGrid([
                      _SyllableItem(
                        arabic: letter.shadda.fatha,
                        label: loc.shaddaFathaLabel,
                        hint: loc.shaddaFathaSound,
                      ),
                      _SyllableItem(
                        arabic: letter.shadda.kasra,
                        label: loc.shaddaKasraLabel,
                        hint: loc.shaddaKasraSound,
                      ),
                      _SyllableItem(
                        arabic: letter.shadda.damma,
                        label: loc.shaddaDammaLabel,
                        hint: loc.shaddaDammaSound,
                      ),
                    ], crossAxisCount: 3),
                  ],
                ),
              ),
              _buildBottomNav(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(ArabicLetter letter) {
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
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
                  loc.letterIndexOfTotal(letter.id, widget.letters.length),
                  style: TextStyle(
                    color: colors.textSecondary,
                    fontSize: 12,
                  ),
                ),
                Text(
                  '${letter.name} — ${letter.arabicName}',
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: colors.goldAccent,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCard(ArabicLetter letter) {
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final isSpeaking = _activeSpeech == letter.forms.isolated;
    return GlassBox(
      borderRadius: 28,
      padding: const EdgeInsets.all(22),
      borderColor: colors.goldBorder,
      child: Column(
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => _speak(letter.forms.isolated),
                child: Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    gradient: colors.surfaceGradient,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: isSpeaking
                          ? colors.goldBright
                          : colors.goldBorder,
                      width: isSpeaking ? 2 : 1,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    letter.forms.isolated,
                    style: GoogleFonts.amiri(
                      fontSize: 54,
                      height: 1.2,
                      color: colors.goldBright,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      letter.name,
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        color: colors.textPrimary,
                      ),
                    ),
                    Text(
                      loc.phoneticSoundLabel(letter.phonetic),
                      style: TextStyle(
                        color: colors.goldAccent,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: () => _speak(letter.forms.isolated),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          gradient: colors.goldGradient,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              LucideIcons.volume2,
                              color: colors.background,
                              size: 16,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              loc.listen,
                              style: TextStyle(
                                color: colors.background,
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (letter.nonConnector) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: colors.goldAccent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: colors.goldBorder),
              ),
              child: Row(
                children: [
                  Icon(
                    LucideIcons.unlink,
                    color: colors.goldAccent,
                    size: 16,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      loc.nonConnectorLetterNote,
                      style: TextStyle(
                        color: colors.goldBright,
                        fontSize: 12.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    final colors = context.appColors;
    return Text(
      title,
      style: TextStyle(
        color: colors.textSecondary,
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.4,
      ),
    );
  }

  Widget _buildPositionsGrid(ArabicLetter letter) {
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final positions = [
      (loc.posIsolatedLabel, letter.forms.isolated, loc.posIsolatedHint),
      (loc.posInitialLabel, letter.forms.initial, loc.posInitialHint),
      (loc.posMedialLabel, letter.forms.medial, loc.posMedialHint),
      (loc.posFinalLabel, letter.forms.finalForm, loc.posFinalHint),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: positions.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.85,
      ),
      itemBuilder: (_, i) {
        final item = positions[i];
        return GlassBox(
          borderRadius: 18,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
          onTap: () => _speak(letter.forms.isolated),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                item.$2,
                textDirection: TextDirection.rtl,
                style: GoogleFonts.amiri(
                  fontSize: 30,
                  height: 1.2,
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                item.$1,
                style: TextStyle(
                  color: colors.goldAccent,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                item.$3,
                style: TextStyle(
                  color: colors.textSecondary,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSyllableGrid(
    List<_SyllableItem> items, {
    int crossAxisCount = 2,
  }) {
    final colors = context.appColors;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: crossAxisCount == 2 ? 1.55 : 0.95,
      ),
      itemBuilder: (_, i) {
        final item = items[i];
        final isSpeaking = _activeSpeech == item.arabic;
        return GlassBox(
          borderRadius: 20,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          borderColor: isSpeaking ? colors.goldBright : colors.borderSubtle,
          onTap: () => _speak(item.arabic),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    item.arabic,
                    textDirection: TextDirection.rtl,
                    style: GoogleFonts.amiri(
                      fontSize: 32,
                      height: 1.25,
                      color: isSpeaking
                          ? colors.goldBright
                          : colors.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: colors.goldAccent,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                item.hint,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: colors.textSecondary,
                  fontSize: 10.5,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBottomNav() {
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final hasPrev = _currentIndex > 0;
    final hasNext = _currentIndex < widget.letters.length - 1;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 14),
      child: Row(
        children: [
          Expanded(
            child: GlassBox(
              borderRadius: 18,
              padding: const EdgeInsets.symmetric(vertical: 12),
              onTap: hasPrev
                  ? () => setState(() => _currentIndex--)
                  : null,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    LucideIcons.chevronLeft,
                    size: 18,
                    color: hasPrev
                        ? colors.textPrimary
                        : colors.textSecondary.withValues(alpha: 0.35),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    loc.previousLabel,
                    style: TextStyle(
                      color: hasPrev
                          ? colors.textPrimary
                          : colors.textSecondary.withValues(alpha: 0.35),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GlassBox(
              borderRadius: 18,
              padding: const EdgeInsets.symmetric(vertical: 12),
              borderColor: hasNext ? colors.goldBorder : colors.borderSubtle,
              onTap: hasNext
                  ? () => setState(() => _currentIndex++)
                  : null,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    loc.nextLabel,
                    style: TextStyle(
                      color: hasNext
                          ? colors.goldAccent
                          : colors.textSecondary.withValues(alpha: 0.35),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    LucideIcons.chevronRight,
                    size: 18,
                    color: hasNext
                        ? colors.goldAccent
                        : colors.textSecondary.withValues(alpha: 0.35),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SyllableItem {
  final String arabic;
  final String label;
  final String hint;

  const _SyllableItem({
    required this.arabic,
    required this.label,
    required this.hint,
  });
}
