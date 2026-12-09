import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../controllers/app_provider.dart';
import '../../core/theme.dart';
import '../../core/cover_helper.dart';
import '../widgets/glass_box.dart';
import 'reciters_screen.dart';
import 'player_screen.dart';
import 'downloads_screen.dart';
import 'surahs_screen.dart';
import 'arabic_learning_screen.dart';

class _Pick {
  final int surahId;
  final String title;
  final String reciter;
  const _Pick(this.surahId, this.title, this.reciter);
}

const _resumePicks = [
  _Pick(1, 'Al-Fatiha', 'Mishary Alafasy'),
  _Pick(2, 'Al-Baqarah', 'Yasser Al-Dosari'),
  _Pick(18, 'Al-Kahf', 'Saad Al Ghamdi'),
];

const _recommendedPicks = [
  _Pick(3, 'Al-Imran', 'Saad Al Ghamdi'),
  _Pick(4, 'An-Nisa', 'AbdulBaset'),
  _Pick(36, 'Ya-Sin', 'Mishary Alafasy'),
  _Pick(55, 'Ar-Rahman', 'Mishary Alafasy'),
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const String _fallbackCover = 'assets/images/fond.png';

  String _cover(int surahId) =>
      CoverHelper.getCoverForSurah(surahId) ?? _fallbackCover;

  Future<void> _play(BuildContext context, int surahId) async {
    final provider = context.read<AppProvider>();
    if (provider.surahs.isEmpty) return;
    final surah = provider.surahs.firstWhere(
      (s) => s.id == surahId,
      orElse: () => provider.surahs.first,
    );
    await provider.playSurah(surah);
    if (context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const PlayerScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: AmbientBackground(
        child: provider.isLoading
            ? const Center(
                child: CircularProgressIndicator(color: AppTheme.goldAccent),
              )
            : SafeArea(
                bottom: false,
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(child: _buildHeader(context, provider)),
                    SliverToBoxAdapter(child: _buildSearch(context)),
                    SliverToBoxAdapter(child: _buildHero(context, provider)),
                    SliverToBoxAdapter(child: _buildShortcuts(context, provider)),
                    SliverToBoxAdapter(
                      child: _buildRail(
                        context,
                        title: 'Pour reprendre',
                        picks: _resumePicks,
                      ),
                    ),
                    SliverToBoxAdapter(child: _buildVerse()),
                    SliverToBoxAdapter(
                      child: _buildRail(
                        context,
                        title: 'À écouter ensuite',
                        picks: _recommendedPicks,
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: SizedBox(
                        height: provider.currentSurah != null ? 185 : 115,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  // ───────────────────────── En-tête ─────────────────────────

  Widget _buildHeader(BuildContext context, AppProvider provider) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 20, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'As-salamu alaykum',
                  style: TextStyle(
                    fontSize: 13,
                    letterSpacing: 0.4,
                    color: AppTheme.textSecondary.withValues(alpha: 0.95),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Ratilni',
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 38,
                    height: 1.05,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.goldAccent,
                  ),
                ),
              ],
            ),
          ),
          _buildLanguagePicker(provider),
        ],
      ),
    );
  }

  Widget _buildLanguagePicker(AppProvider provider) {
    return PopupMenuButton<String>(
      tooltip: 'Changer de langue',
      color: AppTheme.surfaceElevated,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppTheme.borderSubtle),
      ),
      onSelected: provider.changeLanguage,
      child: GlassBox(
        borderRadius: 20,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        borderColor: AppTheme.goldBorder,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(LucideIcons.globe, color: AppTheme.goldAccent, size: 16),
            const SizedBox(width: 6),
            Text(
              provider.currentLocale.toUpperCase(),
              style: const TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.6,
              ),
            ),
          ],
        ),
      ),
      itemBuilder: (context) {
        return provider.languages.map((lang) {
          final selected = provider.currentLocale == lang.locale;
          return PopupMenuItem<String>(
            value: lang.locale,
            child: Row(
              children: [
                SizedBox(
                  width: 18,
                  child: selected
                      ? const Icon(LucideIcons.check,
                          color: AppTheme.goldAccent, size: 18)
                      : null,
                ),
                const SizedBox(width: 12),
                Text(
                  lang.native,
                  style: TextStyle(
                    color: selected ? AppTheme.goldAccent : AppTheme.textPrimary,
                    fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
          );
        }).toList();
      },
    );
  }

  // ───────────────────────── Recherche ─────────────────────────

  Widget _buildSearch(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 0),
      child: GlassBox(
        borderRadius: 22,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SurahsScreen()),
        ),
        child: Row(
          children: [
            const Icon(LucideIcons.search,
                color: AppTheme.goldAccent, size: 19),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Rechercher une sourate ou un numéro...',
                style: TextStyle(
                  color: AppTheme.textSecondary.withValues(alpha: 0.9),
                  fontSize: 14,
                ),
              ),
            ),
            Icon(
              LucideIcons.arrowUpRight,
              color: AppTheme.textSecondary.withValues(alpha: 0.6),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────── Carte principale ─────────────────────────

  Widget _buildHero(BuildContext context, AppProvider provider) {
    final current = provider.currentSurah;
    final int surahId = current?.id ?? _resumePicks.first.surahId;
    final String title = current?.name ?? _resumePicks.first.title;
    final String reciter =
        provider.currentReciter?.name ?? _resumePicks.first.reciter;
    final String label = current != null ? 'EN LECTURE' : 'À DÉCOUVRIR';

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 22, 24, 0),
      child: GestureDetector(
        onTap: () => current != null
            ? Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PlayerScreen()),
              )
            : _play(context, surahId),
        child: Container(
          height: 270,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: AppTheme.goldBorder, width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.45),
                blurRadius: 28,
                offset: const Offset(0, 14),
              ),
            ],
            image: DecorationImage(
              image: AssetImage(_cover(surahId)),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppTheme.background.withValues(alpha: 0.12),
                  AppTheme.background.withValues(alpha: 0.55),
                  AppTheme.background.withValues(alpha: 0.94),
                ],
                stops: const [0.0, 0.45, 1.0],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlassBox(
                  borderRadius: 20,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  color: AppTheme.background.withValues(alpha: 0.55),
                  borderColor: AppTheme.goldBorder,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: AppTheme.goldAccent,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        label,
                        style: const TextStyle(
                          color: AppTheme.goldAccent,
                          fontSize: 11,
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 38,
                    height: 1.05,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  reciter,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.78),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
                  decoration: BoxDecoration(
                    gradient: AppTheme.goldGradient,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.goldAccent.withValues(alpha: 0.25),
                        blurRadius: 14,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(LucideIcons.play,
                          color: AppTheme.background, size: 16),
                      const SizedBox(width: 8),
                      Text(
                        current != null ? 'Ouvrir le lecteur' : 'Écouter',
                        style: const TextStyle(
                          color: AppTheme.background,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ───────────────────────── Raccourcis Bento ─────────────────────────

  Widget _buildShortcuts(BuildContext context, AppProvider provider) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
      child: Column(
        children: [
          Row(
        children: [
          Expanded(
            child: GlassBox(
              borderRadius: 24,
              padding: const EdgeInsets.all(16),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RecitersScreen()),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppTheme.goldAccent.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppTheme.goldBorder),
                    ),
                    child: const Icon(LucideIcons.mic,
                        color: AppTheme.goldAccent, size: 19),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Récitateurs',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${provider.reciters.length} voix disponibles',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GlassBox(
              borderRadius: 24,
              padding: const EdgeInsets.all(16),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DownloadsScreen()),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppTheme.goldAccent.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppTheme.goldBorder),
                    ),
                    child: const Icon(LucideIcons.downloadCloud,
                        color: AppTheme.goldAccent, size: 19),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Hors-ligne',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Sourates sauvegardées',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
          const SizedBox(height: 12),
          GlassBox(
            borderRadius: 24,
            padding: const EdgeInsets.all(16),
            borderColor: AppTheme.goldBorder,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ArabicLearningScreen()),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    gradient: AppTheme.goldGradient,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'أ ب',
                    style: GoogleFonts.amiri(
                      color: AppTheme.background,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Apprendre l\'alphabet arabe',
                        style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        '28 lettres, 4 positions, voyelles & assemblage',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  LucideIcons.chevronRight,
                  color: AppTheme.goldAccent,
                  size: 20,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────── Verset du jour ─────────────────────────

  Widget _buildVerse() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
      child: GlassBox(
        borderRadius: 24,
        padding: const EdgeInsets.all(20),
        borderColor: AppTheme.goldBorder,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 3,
                decoration: BoxDecoration(
                  gradient: AppTheme.goldGradient,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(LucideIcons.sparkles,
                            color: AppTheme.goldAccent, size: 14),
                        const SizedBox(width: 6),
                        Text(
                          'VERSET DU JOUR',
                          style: TextStyle(
                            color: AppTheme.goldAccent.withValues(alpha: 0.9),
                            fontSize: 11,
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '« Et en vérité, dans le rappel d\'Allah, les cœurs trouvent la sérénité. »',
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 22,
                        height: 1.32,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Sourate Ar-Ra\'d · 13:28',
                      style: TextStyle(
                        color: AppTheme.goldAccent,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────────────────── Rails horizontaux ─────────────────────────

  Widget _buildRail(
    BuildContext context, {
    required String title,
    required List<_Pick> picks,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SurahsScreen()),
                  ),
                  child: const Text(
                    'Voir tout',
                    style: TextStyle(
                      color: AppTheme.goldAccent,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 205,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: picks.length,
              separatorBuilder: (_, _) => const SizedBox(width: 14),
              itemBuilder: (context, index) => _buildCard(context, picks[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext context, _Pick pick) {
    return GestureDetector(
      onTap: () => _play(context, pick.surahId),
      child: Container(
        width: 148,
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppTheme.borderSubtle),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 136,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(22),
                    ),
                    image: DecorationImage(
                      image: AssetImage(_cover(pick.surahId)),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  right: 10,
                  bottom: 10,
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      gradient: AppTheme.goldGradient,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.4),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: const Icon(
                      LucideIcons.play,
                      color: AppTheme.background,
                      size: 15,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    pick.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    pick.reciter,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
