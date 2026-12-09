import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../controllers/app_provider.dart';
import '../../core/theme.dart';
import '../../core/cover_helper.dart';
import '../widgets/glass_box.dart';
import 'player_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final favoriteSurahs =
        provider.surahs.where((s) => provider.isFavorite(s.id)).toList();

    return Scaffold(
      backgroundColor: AppTheme.background,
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
                          color: AppTheme.goldAccent,
                        ),
                      ),
                    ),
                    if (!provider.isLoading && favoriteSurahs.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppTheme.cardColor,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppTheme.borderSubtle),
                        ),
                        child: Text(
                          '${favoriteSurahs.length}',
                          style: const TextStyle(
                            color: AppTheme.goldAccent,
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
                    ? const Center(
                        child: CircularProgressIndicator(
                            color: AppTheme.goldAccent),
                      )
                    : favoriteSurahs.isEmpty
                        ? _buildEmpty()
                        : ListView.separated(
                            physics: const BouncingScrollPhysics(),
                            itemCount: favoriteSurahs.length,
                            padding: EdgeInsets.fromLTRB(
                              20,
                              8,
                              20,
                              provider.currentSurah != null ? 185 : 115,
                            ),
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) => _buildRow(
                                context, provider, favoriteSurahs[index]),
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmpty() {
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
                color: AppTheme.cardColor,
                border: Border.all(color: AppTheme.goldBorder),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.goldAccent.withValues(alpha: 0.12),
                    blurRadius: 28,
                  ),
                ],
              ),
              child: const Icon(LucideIcons.heart,
                  size: 36, color: AppTheme.goldAccent),
            ),
            const SizedBox(height: 24),
            Text(
              'Aucun favori pour le moment',
              textAlign: TextAlign.center,
              style: GoogleFonts.cormorantGaramond(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Appuyez sur le cœur dans le lecteur pour retrouver ici vos sourates préférées.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(BuildContext context, AppProvider provider, dynamic surah) {
    final place = surah.isMakki ? 'Mekkoise' : 'Médinoise';
    final cover =
        CoverHelper.getCoverForSurah(surah.id) ?? 'assets/images/fond.png';

    return GlassBox(
      borderRadius: 22,
      padding: const EdgeInsets.all(12),
      onTap: () {
        provider.playSurah(surah);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const PlayerScreen()),
        );
      },
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.borderSubtle),
              image: DecorationImage(
                image: AssetImage(cover),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  surah.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Sourate ${surah.id} · $place · Page ${surah.startPage}',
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
          IconButton(
            tooltip: 'Retirer des favoris',
            icon: const Icon(Icons.favorite,
                color: AppTheme.goldAccent, size: 20),
            onPressed: () => provider.toggleFavorite(surah.id),
          ),
          Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(
              gradient: AppTheme.goldGradient,
              shape: BoxShape.circle,
            ),
            child: const Icon(LucideIcons.play,
                color: AppTheme.background, size: 17),
          ),
        ],
      ),
    );
  }
}
