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

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final colors = context.appColors;
    final favoriteSurahs =
        provider.surahs.where((s) => provider.isFavorite(s.id)).toList();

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
                        'Mes favoris',
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 34,
                          fontWeight: FontWeight.w700,
                          color: colors.goldAccent,
                        ),
                      ),
                    ),
                    if (!provider.isLoading && favoriteSurahs.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: colors.cardColor,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: colors.borderSubtle),
                        ),
                        child: Text(
                          '${favoriteSurahs.length}',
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
              Expanded(
                child: provider.isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                            color: colors.goldAccent),
                      )
                    : favoriteSurahs.isEmpty
                        ? _buildEmpty(context)
                        : Column(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(20, 4, 20, 12),
                                child: SurfaceCard(
                                  borderRadius: 20,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 12,
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.favorite,
                                        color: colors.goldAccent,
                                        size: 18,
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          '${favoriteSurahs.length} sourate${favoriteSurahs.length > 1 ? 's' : ''} enregistrée${favoriteSurahs.length > 1 ? 's' : ''}',
                                          style: TextStyle(
                                            color: colors.textSecondary,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          provider
                                              .playSurah(favoriteSurahs.first);
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) =>
                                                  const PlayerScreen(),
                                            ),
                                          );
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 7,
                                          ),
                                          decoration: BoxDecoration(
                                            gradient: colors.goldGradient,
                                            borderRadius:
                                                BorderRadius.circular(14),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                LucideIcons.play,
                                                color: colors.background,
                                                size: 13,
                                              ),
                                              const SizedBox(width: 6),
                                              Text(
                                                'Écouter',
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
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 14,
                                    mainAxisSpacing: 14,
                                    childAspectRatio: 0.78,
                                  ),
                                  itemCount: favoriteSurahs.length,
                                  itemBuilder: (context, index) => _buildCard(
                                    context,
                                    provider,
                                    favoriteSurahs[index],
                                  ),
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

  Widget _buildEmpty(BuildContext context) {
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
              child: Icon(LucideIcons.heart,
                  size: 36, color: colors.goldAccent),
            ),
            const SizedBox(height: 24),
            Text(
              'Aucun favori pour le moment',
              textAlign: TextAlign.center,
              style: GoogleFonts.cormorantGaramond(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: colors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Appuyez sur le cœur dans le lecteur pour retrouver ici vos sourates préférées.',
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
    final colors = context.appColors;
    final place = surah.isMakki ? 'Mekkoise' : 'Médinoise';
    final badgeColor = surah.isMakki ? colors.goldAccent : colors.emeraldAccent;
    final cover =
        CoverHelper.getCoverForSurah(surah.id) ?? 'assets/images/fond.png';
    final isCurrent = provider.currentSurah?.id == surah.id;

    return SurahGridCard(
      surahId: surah.id,
      title: surah.name,
      subtitle: 'p.${surah.startPage}',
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
