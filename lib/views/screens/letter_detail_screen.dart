import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/theme.dart';
import '../../models/arabic_letter_model.dart';
import '../../services/arabic_tts_service.dart';
import '../widgets/glass_box.dart';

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
    final letter = _letter;

    return Scaffold(
      backgroundColor: AppTheme.background,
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
                    _buildSectionTitle('Les 4 positions dans le mot'),
                    const SizedBox(height: 10),
                    _buildPositionsGrid(letter),
                    const SizedBox(height: 22),
                    _buildSectionTitle('Voyelles courtes (Harakat)'),
                    const SizedBox(height: 10),
                    _buildSyllableGrid([
                      _SyllableItem(
                        arabic: letter.vowels.fatha,
                        label: 'Fatha',
                        hint: '[a] court',
                      ),
                      _SyllableItem(
                        arabic: letter.vowels.kasra,
                        label: 'Kasra',
                        hint: '[i] court',
                      ),
                      _SyllableItem(
                        arabic: letter.vowels.damma,
                        label: 'Damma',
                        hint: '[ou] court',
                      ),
                      _SyllableItem(
                        arabic: letter.vowels.sukun,
                        label: 'Sukun',
                        hint: 'Consonne sèche',
                      ),
                    ]),
                    const SizedBox(height: 22),
                    _buildSectionTitle('Voyelles longues (Madd)'),
                    const SizedBox(height: 10),
                    _buildSyllableGrid([
                      _SyllableItem(
                        arabic: letter.madd.alif,
                        label: 'Madd Alif',
                        hint: '[ā] long',
                      ),
                      _SyllableItem(
                        arabic: letter.madd.ya,
                        label: 'Madd Ya',
                        hint: '[ī] long',
                      ),
                      _SyllableItem(
                        arabic: letter.madd.waw,
                        label: 'Madd Waw',
                        hint: '[ū] long',
                      ),
                    ], crossAxisCount: 3),
                    const SizedBox(height: 22),
                    _buildSectionTitle('Tanween (Double voyelle finale)'),
                    const SizedBox(height: 10),
                    _buildSyllableGrid([
                      _SyllableItem(
                        arabic: letter.tanween.fathatan,
                        label: 'Fathatan',
                        hint: '[an]',
                      ),
                      _SyllableItem(
                        arabic: letter.tanween.kasratan,
                        label: 'Kasratan',
                        hint: '[in]',
                      ),
                      _SyllableItem(
                        arabic: letter.tanween.dammatan,
                        label: 'Dammatan',
                        hint: '[oun]',
                      ),
                    ], crossAxisCount: 3),
                    const SizedBox(height: 22),
                    _buildSectionTitle('Shadda (Consonne doublée)'),
                    const SizedBox(height: 10),
                    _buildSyllableGrid([
                      _SyllableItem(
                        arabic: letter.shadda.fatha,
                        label: 'Shadda + Fatha',
                        hint: 'Double + [a]',
                      ),
                      _SyllableItem(
                        arabic: letter.shadda.kasra,
                        label: 'Shadda + Kasra',
                        hint: 'Double + [i]',
                      ),
                      _SyllableItem(
                        arabic: letter.shadda.damma,
                        label: 'Shadda + Damma',
                        hint: 'Double + [ou]',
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
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
      child: Row(
        children: [
          GlassBox(
            borderRadius: 16,
            padding: const EdgeInsets.all(10),
            onTap: () => Navigator.pop(context),
            child: const Icon(
              LucideIcons.arrowLeft,
              color: AppTheme.textPrimary,
              size: 20,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Lettre ${letter.id} / ${widget.letters.length}',
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 12,
                  ),
                ),
                Text(
                  '${letter.name} — ${letter.arabicName}',
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.goldAccent,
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
    final isSpeaking = _activeSpeech == letter.forms.isolated;
    return GlassBox(
      borderRadius: 28,
      padding: const EdgeInsets.all(22),
      borderColor: AppTheme.goldBorder,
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
                    gradient: AppTheme.surfaceGradient,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: isSpeaking
                          ? AppTheme.goldBright
                          : AppTheme.goldBorder,
                      width: isSpeaking ? 2 : 1,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    letter.forms.isolated,
                    style: GoogleFonts.amiri(
                      fontSize: 54,
                      height: 1.2,
                      color: AppTheme.goldBright,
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
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    Text(
                      'Son : [${letter.phonetic}]',
                      style: const TextStyle(
                        color: AppTheme.goldAccent,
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
                          gradient: AppTheme.goldGradient,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              LucideIcons.volume2,
                              color: AppTheme.background,
                              size: 16,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Écouter',
                              style: TextStyle(
                                color: AppTheme.background,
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
                color: AppTheme.goldAccent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.goldBorder),
              ),
              child: const Row(
                children: [
                  Icon(
                    LucideIcons.unlink,
                    color: AppTheme.goldAccent,
                    size: 16,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Lettre non-liante : ne s\'attache jamais à la lettre suivante.',
                      style: TextStyle(
                        color: AppTheme.goldBright,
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
    return Text(
      title,
      style: const TextStyle(
        color: AppTheme.textSecondary,
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.4,
      ),
    );
  }

  Widget _buildPositionsGrid(ArabicLetter letter) {
    final positions = [
      ('Isolée', letter.forms.isolated, 'Seule'),
      ('Initiale', letter.forms.initial, 'Début'),
      ('Médiane', letter.forms.medial, 'Milieu'),
      ('Finale', letter.forms.finalForm, 'Fin'),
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
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                item.$1,
                style: const TextStyle(
                  color: AppTheme.goldAccent,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                item.$3,
                style: const TextStyle(
                  color: AppTheme.textSecondary,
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
          borderColor: isSpeaking ? AppTheme.goldBright : AppTheme.borderSubtle,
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
                          ? AppTheme.goldBright
                          : AppTheme.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppTheme.goldAccent,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                item.hint,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppTheme.textSecondary,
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
                        ? AppTheme.textPrimary
                        : AppTheme.textSecondary.withValues(alpha: 0.35),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Précédente',
                    style: TextStyle(
                      color: hasPrev
                          ? AppTheme.textPrimary
                          : AppTheme.textSecondary.withValues(alpha: 0.35),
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
              borderColor: hasNext ? AppTheme.goldBorder : AppTheme.borderSubtle,
              onTap: hasNext
                  ? () => setState(() => _currentIndex++)
                  : null,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Suivante',
                    style: TextStyle(
                      color: hasNext
                          ? AppTheme.goldAccent
                          : AppTheme.textSecondary.withValues(alpha: 0.35),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    LucideIcons.chevronRight,
                    size: 18,
                    color: hasNext
                        ? AppTheme.goldAccent
                        : AppTheme.textSecondary.withValues(alpha: 0.35),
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
