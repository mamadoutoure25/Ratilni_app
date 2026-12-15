import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../controllers/app_provider.dart';
import '../../core/theme.dart';
import '../../core/cover_helper.dart';
import '../widgets/glass_box.dart';
import '../widgets/modern_cards.dart';
import 'reciters_screen.dart';
import 'player_screen.dart';
import 'downloads_screen.dart';
import 'surahs_screen.dart';
import 'arabic_learning_screen.dart';
import 'tafsir_screen.dart';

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
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      body: AmbientBackground(
        child: provider.isLoading
            ? Center(
                child: CircularProgressIndicator(color: colors.goldAccent),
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
                    SliverToBoxAdapter(child: _buildVerse(context)),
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
    final colors = context.appColors;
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
                    color: colors.textSecondary.withValues(alpha: 0.95),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Ratilni',
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 38,
                    height: 1.05,
                    fontWeight: FontWeight.w700,
                    color: colors.goldAccent,
                  ),
                ),
              ],
            ),
          ),
          _buildLanguagePicker(context, provider),
        ],
      ),
    );
  }

  Widget _buildLanguagePicker(BuildContext context, AppProvider provider) {
    final colors = context.appColors;
    return PopupMenuButton<String>(
      tooltip: 'Changer de langue',
      color: colors.surfaceElevated,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: colors.borderSubtle),
      ),
      onSelected: provider.changeLanguage,
      child: GlassBox(
        borderRadius: 20,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        borderColor: colors.goldBorder,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(LucideIcons.globe, color: colors.goldAccent, size: 16),
            const SizedBox(width: 6),
            Text(
              provider.currentLocale.toUpperCase(),
              style: TextStyle(
                color: colors.textPrimary,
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
                      ? Icon(LucideIcons.check,
                          color: colors.goldAccent, size: 18)
                      : null,
                ),
                const SizedBox(width: 12),
                Text(
                  lang.native,
                  style: TextStyle(
                    color: selected ? colors.goldAccent : colors.textPrimary,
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
    final colors = context.appColors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 0),
      child: SurfaceCard(
        borderRadius: 22,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SurahsScreen()),
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: colors.goldAccent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(LucideIcons.search, color: colors.goldAccent, size: 17),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Rechercher une sourate ou un numéro...',
                style: TextStyle(
                  color: colors.textSecondary.withValues(alpha: 0.9),
                  fontSize: 14,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
              decoration: BoxDecoration(
                color: colors.surfaceElevated,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: colors.borderSubtle),
              ),
              child: Text(
                '114',
                style: TextStyle(
                  color: colors.goldAccent,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────── Carte principale ─────────────────────────

  Widget _buildHero(BuildContext context, AppProvider provider) {
    final colors = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final current = provider.currentSurah;
    final int surahId = current?.id ?? _resumePicks.first.surahId;
    final String title = current?.name ?? _resumePicks.first.title;
    final String reciter =
        provider.currentReciter?.name ?? _resumePicks.first.reciter;
    final String label = current != null ? 'EN LECTURE' : 'À DÉCOUVRIR';
    final isFav = provider.isFavorite(surahId);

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
          height: 276,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            border: Border.all(
              color: isDark ? colors.goldBorder : colors.borderSubtle,
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.48 : 0.14),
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
                  colors.background.withValues(alpha: 0.14),
                  colors.background.withValues(alpha: 0.56),
                  colors.background.withValues(alpha: 0.96),
                ],
                stops: const [0.0, 0.44, 1.0],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GlassBox(
                      borderRadius: 20,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      color: colors.background.withValues(alpha: 0.65),
                      borderColor: colors.goldBorder,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 7,
                            height: 7,
                            decoration: BoxDecoration(
                              color: current != null
                                  ? colors.emeraldAccent
                                  : colors.goldAccent,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            label,
                            style: TextStyle(
                              color: colors.goldBright,
                              fontSize: 11,
                              letterSpacing: 1.2,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GlassBox(
                      borderRadius: 14,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      color: colors.background.withValues(alpha: 0.58),
                      borderColor: colors.borderSubtle,
                      child: Text(
                        'Sourate ${surahId.toString().padLeft(2, '0')}',
                        style: TextStyle(
                          color: colors.textPrimary,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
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
                    color: colors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  reciter,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: colors.textPrimary.withValues(alpha: 0.78),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 11,
                      ),
                      decoration: BoxDecoration(
                        gradient: colors.goldGradient,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: colors.goldAccent.withValues(alpha: 0.28),
                            blurRadius: 14,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            current != null
                                ? LucideIcons.audioLines
                                : LucideIcons.play,
                            color: colors.background,
                            size: 16,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            current != null ? 'Ouvrir le lecteur' : 'Écouter',
                            style: TextStyle(
                              color: colors.background,
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () => provider.toggleFavorite(surahId),
                      child: GlassBox(
                        borderRadius: 24,
                        padding: const EdgeInsets.all(11),
                        color: colors.background.withValues(alpha: 0.55),
                        borderColor:
                            isFav ? colors.goldBorder : colors.borderSubtle,
                        child: Icon(
                          isFav ? Icons.favorite : LucideIcons.heart,
                          color: isFav ? colors.goldAccent : colors.textPrimary,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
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
    final colors = context.appColors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: BentoActionCard(
                  icon: LucideIcons.mic,
                  title: 'Récitateurs',
                  subtitle: '${provider.reciters.length} voix disponibles',
                  badgeText: '${provider.reciters.length}',
                  accentColor: colors.goldAccent,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RecitersScreen()),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: BentoActionCard(
                  icon: LucideIcons.downloadCloud,
                  title: 'Hors-ligne',
                  subtitle: 'Sourates sauvegardées',
                  accentColor: colors.emeraldAccent,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const DownloadsScreen()),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SurfaceCard(
            borderRadius: 24,
            highlighted: true,
            padding: const EdgeInsets.all(16),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ArabicLearningScreen()),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: colors.goldGradient,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: colors.goldAccent.withValues(alpha: 0.25),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'أ ب',
                    style: GoogleFonts.amiri(
                      color: colors.background,
                      fontWeight: FontWeight.w700,
                      fontSize: 19,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Apprendre l\'alphabet arabe',
                        style: TextStyle(
                          color: colors.textPrimary,
                          fontWeight: FontWeight.w700,
                          fontSize: 15.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '28 lettres, 4 positions, voyelles & assemblage',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: colors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: colors.goldAccent.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    LucideIcons.chevronRight,
                    color: colors.goldAccent,
                    size: 18,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SurfaceCard(
            borderRadius: 24,
            padding: const EdgeInsets.all(16),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TafsirScreen()),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: colors.emeraldAccent.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: colors.emeraldAccent.withValues(alpha: 0.28),
                    ),
                  ),
                  child: Icon(
                    LucideIcons.bookOpenText,
                    color: colors.emeraldAccent,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tafsir des sourates & versets',
                        style: TextStyle(
                          color: colors.textPrimary,
                          fontWeight: FontWeight.w700,
                          fontSize: 15.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Explication en français, arabe & anglais',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: colors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: colors.emeraldAccent.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    LucideIcons.chevronRight,
                    color: colors.emeraldAccent,
                    size: 18,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────── Verset du jour ─────────────────────────

  Widget _buildVerse(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(24, 26, 24, 0),
      child: EditorialQuoteCard(
        label: 'VERSET DU JOUR',
        quote:
            '« Et en vérité, dans le rappel d\'Allah, les cœurs trouvent la sérénité. »',
        source: 'Sourate Ar-Ra\'d · 13:28',
      ),
    );
  }

  // ───────────────────────── Rails horizontaux ─────────────────────────

  Widget _buildRail(
    BuildContext context, {
    required String title,
    required List<_Pick> picks,
  }) {
    final colors = context.appColors;
    final currentId = context.watch<AppProvider>().currentSurah?.id;
    return Padding(
      padding: const EdgeInsets.only(top: 30),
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
                    color: colors.textPrimary,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SurahsScreen()),
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: colors.goldAccent.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: colors.goldAccent.withValues(alpha: 0.22),
                      ),
                    ),
                    child: Text(
                      'Voir tout',
                      style: TextStyle(
                        color: colors.goldAccent,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 215,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: picks.length,
              separatorBuilder: (_, _) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                final pick = picks[index];
                return SurahPosterCard(
                  surahId: pick.surahId,
                  title: pick.title,
                  subtitle: pick.reciter,
                  coverAsset: _cover(pick.surahId),
                  isPlaying: currentId == pick.surahId,
                  onTap: () => _play(context, pick.surahId),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
