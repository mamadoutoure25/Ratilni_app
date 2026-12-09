import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../controllers/app_provider.dart';
import '../../core/theme.dart';
import '../widgets/glass_box.dart';
import 'downloads_screen.dart';
import 'reciters_screen.dart';
import 'arabic_learning_screen.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final currentLangName = provider.languages.isNotEmpty
        ? provider.languages
            .firstWhere(
              (l) => l.locale == provider.currentLocale,
              orElse: () => provider.languages.first,
            )
            .native
        : provider.currentLocale.toUpperCase();

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: AmbientBackground(
        child: SafeArea(
          bottom: false,
          child: ListView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              20,
              12,
              20,
              provider.currentSurah != null ? 185 : 115,
            ),
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 20),
                child: Text(
                  'Plus',
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.goldAccent,
                  ),
                ),
              ),
              // App identity banner
              GlassBox(
                borderRadius: 26,
                padding: const EdgeInsets.all(20),
                borderColor: AppTheme.goldBorder,
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: AppTheme.goldGradient,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        LucideIcons.bookOpen,
                        color: AppTheme.background,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Ratilni',
                            style: GoogleFonts.cormorantGaramond(
                              fontSize: 26,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                          const Text(
                            'Coran Audio & Hadiths',
                            style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 26),
              _buildSectionTitle('Bibliothèque & Préférences'),
              _buildSettingsTile(
                icon: LucideIcons.languages,
                title: 'Apprendre à lire l\'arabe',
                subtitle: '28 lettres, voyelles & assemblage',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ArabicLearningScreen(),
                  ),
                ),
              ),
              _buildSettingsTile(
                icon: LucideIcons.mic,
                title: 'Récitateurs',
                subtitle: provider.currentReciter?.name ?? 'Choisir une voix',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RecitersScreen()),
                ),
              ),
              _buildSettingsTile(
                icon: LucideIcons.downloadCloud,
                title: 'Téléchargements hors-ligne',
                subtitle: 'Gérer les sourates sauvegardées',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DownloadsScreen()),
                ),
              ),
              _buildSettingsTile(
                icon: LucideIcons.globe,
                title: 'Langue',
                subtitle: currentLangName,
                onTap: () => _showLanguageDialog(context, provider),
              ),
              _buildSettingsTile(
                icon: LucideIcons.bell,
                title: 'Notifications',
                subtitle: 'Gérer les alertes',
                onTap: () {},
              ),
              const SizedBox(height: 20),
              _buildSectionTitle('À propos'),
              _buildSettingsTile(
                icon: LucideIcons.info,
                title: 'À propos de Ratilni',
                onTap: () {},
              ),
              _buildSettingsTile(
                icon: LucideIcons.shield,
                title: 'Politique de confidentialité',
                onTap: () {},
              ),
              _buildSettingsTile(
                icon: LucideIcons.star,
                title: 'Évaluer l\'application',
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: AppTheme.goldAccent,
          fontSize: 11,
          letterSpacing: 1.2,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassBox(
        borderRadius: 20,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        onTap: onTap,
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppTheme.goldAccent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppTheme.goldAccent, size: 19),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const Icon(LucideIcons.chevronRight,
                color: AppTheme.textSecondary, size: 18),
          ],
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, AppProvider provider) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            'Choisir la langue',
            style: GoogleFonts.cormorantGaramond(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: AppTheme.goldAccent,
            ),
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: provider.languages.length,
              itemBuilder: (context, index) {
                final lang = provider.languages[index];
                final selected = provider.currentLocale == lang.locale;
                return ListTile(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  title: Text(
                    lang.native,
                    style: TextStyle(
                      color: selected
                          ? AppTheme.goldAccent
                          : AppTheme.textPrimary,
                      fontWeight:
                          selected ? FontWeight.w700 : FontWeight.normal,
                    ),
                  ),
                  trailing: selected
                      ? const Icon(LucideIcons.check,
                          color: AppTheme.goldAccent, size: 18)
                      : null,
                  onTap: () {
                    provider.changeLanguage(lang.locale);
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }
}
