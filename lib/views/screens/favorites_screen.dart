import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../controllers/app_provider.dart';
import '../../core/theme.dart';
import '../../core/cover_helper.dart';
import '../widgets/glass_box.dart';
import '../widgets/modern_cards.dart';
import 'player_screen.dart';
import '../../utils/l10n/app_localizations.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  int _selectedTab = 0; // 0 = Sourates, 1 = Récitateurs

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final provider = context.watch<AppProvider>();
    final colors = context.appColors;
    final favoriteSurahs =
        provider.surahs.where((s) => provider.isFavorite(s.id)).toList();
    final favoriteReciters = provider.reciters
        .where((r) => provider.isFavoriteReciter(r.id))
        .toList();

    final count =
        _selectedTab == 0 ? favoriteSurahs.length : favoriteReciters.length;

    return Scaffold(
      backgroundColor: colors.background,
      body: AmbientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        loc.myFavoritesTitle,
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 34,
                          fontWeight: FontWeight.w700,
                          color: colors.goldAccent,
                        ),
                      ),
                    ),
                    if (!provider.isLoading && count > 0)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: colors.cardColor,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: colors.borderSubtle),
                        ),
                        child: Text(
                          '$count',
                          style: TextStyle(
                            color: colors.goldAccent,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              _buildTabs(
                context,
                surahCount: favoriteSurahs.length,
                reciterCount: favoriteReciters.length,
              ),
              Expanded(
                child: provider.isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                            color: colors.goldAccent),
                      )
                    : _selectedTab == 0
                        ? _buildSurahsTab(context, provider, favoriteSurahs)
                        : _buildRecitersTab(
                            context, provider, favoriteReciters),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabs(
    BuildContext context, {
    required int surahCount,
    required int reciterCount,
  }) {
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final labels = [
      loc.surahsCountTab(surahCount),
      loc.recitersCountTab(reciterCount),
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: colors.surfaceElevated,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.borderSubtle),
        ),
        child: Row(
          children: List.generate(labels.length, (i) {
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
                    labels[i],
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

  Widget _buildSurahsTab(
    BuildContext context,
    AppProvider provider,
    List<dynamic> favoriteSurahs,
  ) {
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    if (favoriteSurahs.isEmpty) {
      return _buildEmpty(
        context,
        icon: LucideIcons.heart,
        title: loc.noFavoriteSurahTitle,
        subtitle: loc.noFavoriteSurahSubtitle,
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          child: SurfaceCard(
            borderRadius: 20,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(Icons.favorite, color: colors.goldAccent, size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    loc.savedSurahsCount(favoriteSurahs.length),
                    style: TextStyle(
                      color: colors.textSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    provider.playSurah(favoriteSurahs.first);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const PlayerScreen()),
                    );
                  },
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                    decoration: BoxDecoration(
                      gradient: colors.goldGradient,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(LucideIcons.play,
                            color: colors.background, size: 13),
                        const SizedBox(width: 6),
                        Text(
                          loc.listen,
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
          ),
        ),
        Expanded(
          child: GridView.builder(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              20,
              0,
              20,
              provider.currentSurah != null ? 175 : 110,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.78,
            ),
            itemCount: favoriteSurahs.length,
            itemBuilder: (context, index) =>
                _buildCard(context, provider, favoriteSurahs[index]),
          ),
        ),
      ],
    );
  }

  Widget _buildRecitersTab(
    BuildContext context,
    AppProvider provider,
    List<dynamic> favoriteReciters,
  ) {
    final loc = AppLocalizations.of(context)!;
    if (favoriteReciters.isEmpty) {
      return _buildEmpty(
        context,
        icon: LucideIcons.mic,
        title: loc.noFavoriteReciterTitle,
        subtitle: loc.noFavoriteReciterSubtitle,
      );
    }

    return GridView.builder(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        provider.currentSurah != null ? 175 : 110,
      ),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.05,
      ),
      itemCount: favoriteReciters.length,
      itemBuilder: (context, index) {
        final reciter = favoriteReciters[index];
        final isSelected = provider.currentReciter?.id == reciter.id;
        final total =
            reciter.moshaf.isNotEmpty ? reciter.moshaf.first.surahTotal : 114;
        return ReciterGridCard(
          name: reciter.name,
          surahTotal: total,
          isSelected: isSelected,
          isFavorite: true,
          onFavoriteTap: () => provider.toggleFavoriteReciter(reciter.id),
          onTap: () {
            provider.setReciter(reciter);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(loc.reciterSelectedSnack(reciter.name))),
            );
          },
        );
      },
    );
  }

  Widget _buildEmpty(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final colors = context.appColors;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 92,
              height: 92,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.cardColor,
                border: Border.all(color: colors.goldBorder),
                boxShadow: [
                  BoxShadow(
                    color: colors.goldAccent.withValues(alpha: 0.12),
                    blurRadius: 28,
                  ),
                ],
              ),
              child: Icon(icon, size: 36, color: colors.goldAccent),
            ),
            const SizedBox(height: 24),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.cormorantGaramond(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: colors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.textSecondary,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(
      BuildContext context, AppProvider provider, dynamic surah) {
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final place = surah.isMakki ? loc.makkiLabel : loc.madaniLabel;
    final badgeColor = surah.isMakki ? colors.goldAccent : colors.emeraldAccent;
    final cover =
        CoverHelper.getCoverForSurah(surah.id) ?? 'assets/images/fond.png';
    final isCurrent = provider.currentSurah?.id == surah.id;

    return SurahGridCard(
      surahId: surah.id,
      title: surah.name,
      subtitle: loc.pageShort(surah.startPage),
      badgeText: place,
      badgeColor: badgeColor,
      coverAsset: cover,
      isPlaying: isCurrent,
      actionIcon: Icons.favorite,
      actionColor: colors.goldBright,
      onActionTap: () => provider.toggleFavorite(surah.id),
      onTap: () {
        provider.playSurah(surah);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const PlayerScreen()),
        );
      },
    );
  }
}
