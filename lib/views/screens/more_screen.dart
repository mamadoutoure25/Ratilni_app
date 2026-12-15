import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../controllers/app_provider.dart';
import '../../core/theme.dart';
import '../widgets/glass_box.dart';
import '../widgets/modern_cards.dart';
import 'downloads_screen.dart';
import 'reciters_screen.dart';
import 'arabic_learning_screen.dart';
import 'tafsir_screen.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  String _themeLabel(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'Clair';
      case ThemeMode.dark:
        return 'Sombre';
      case ThemeMode.system:
        return 'Système';
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final colors = context.appColors;
    final currentLangName = provider.languages.isNotEmpty
        ? provider.languages
            .firstWhere(
              (l) => l.locale == provider.currentLocale,
              orElse: () => provider.languages.first,
            )
            .native
        : provider.currentLocale.toUpperCase();

    return Scaffold(
      backgroundColor: colors.background,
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
                    color: colors.goldAccent,
                  ),
                ),
              ),
              // App identity banner
              SurfaceCard(
                borderRadius: 26,
                highlighted: true,
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: colors.goldGradient,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: colors.goldAccent.withValues(alpha: 0.25),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(
                        LucideIcons.bookOpen,
                        color: colors.background,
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
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                              color: colors.textPrimary,
                            ),
                          ),
                          Text(
                            'Coran Audio & Hadiths',
                            style: TextStyle(
                              color: colors.textSecondary,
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
              _buildSectionTitle(context, 'Bibliothèque & Préférences'),
              SettingsGroupCard(
                children: [
                  _buildSettingsTile(
                    context: context,
                    icon: LucideIcons.bookOpenText,
                    title: 'Tafsir des sourates & versets',
                    subtitle: 'Français (Al-Mukhtasar), Arabe & Anglais',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TafsirScreen(),
                      ),
                    ),
                  ),
                  _buildSettingsTile(
                    context: context,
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
                    context: context,
                    icon: LucideIcons.mic,
                    title: 'Récitateurs',
                    subtitle:
                        provider.currentReciter?.name ?? 'Choisir une voix',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const RecitersScreen()),
                    ),
                  ),
                  _buildSettingsTile(
                    context: context,
                    icon: LucideIcons.downloadCloud,
                    title: 'Téléchargements hors-ligne',
                    subtitle: 'Gérer les sourates sauvegardées',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const DownloadsScreen()),
                    ),
                  ),
                  _buildSettingsTile(
                    context: context,
                    icon: Theme.of(context).brightness == Brightness.dark
                        ? LucideIcons.moon
                        : LucideIcons.sun,
                    title: 'Apparence',
                    subtitle: _themeLabel(provider.themeMode),
                    onTap: () => _showThemeDialog(context, provider),
                  ),
                  _buildSettingsTile(
                    context: context,
                    icon: LucideIcons.globe,
                    title: 'Langue',
                    subtitle: currentLangName,
                    onTap: () => _showLanguageDialog(context, provider),
                  ),
                  _buildSettingsTile(
                    context: context,
                    icon: LucideIcons.bell,
                    title: 'Notifications',
                    subtitle: 'Gérer les alertes',
                    onTap: () {},
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildSectionTitle(context, 'À propos'),
              SettingsGroupCard(
                children: [
                  _buildSettingsTile(
                    context: context,
                    icon: LucideIcons.info,
                    title: 'À propos de Ratilni',
                    onTap: () {},
                  ),
                  _buildSettingsTile(
                    context: context,
                    icon: LucideIcons.shield,
                    title: 'Politique de confidentialité',
                    onTap: () {},
                  ),
                  _buildSettingsTile(
                    context: context,
                    icon: LucideIcons.star,
                    title: 'Évaluer l\'application',
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    final colors = context.appColors;
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: colors.goldAccent,
          fontSize: 11,
          letterSpacing: 1.2,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    final colors = context.appColors;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        splashColor: colors.goldAccent.withValues(alpha: 0.08),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: colors.goldAccent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: colors.goldAccent, size: 19),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: colors.textPrimary,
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
                        style: TextStyle(
                          color: colors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Icon(
                LucideIcons.chevronRight,
                color: colors.textSecondary,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showThemeDialog(BuildContext context, AppProvider provider) {
    final colors = context.appColors;
    final options = [
      (ThemeMode.light, 'Clair', LucideIcons.sun),
      (ThemeMode.dark, 'Sombre', LucideIcons.moon),
      (ThemeMode.system, 'Système', LucideIcons.smartphone),
    ];

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            'Apparence',
            style: GoogleFonts.cormorantGaramond(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: colors.goldAccent,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: options.map((entry) {
              final mode = entry.$1;
              final label = entry.$2;
              final icon = entry.$3;
              final selected = provider.themeMode == mode;
              return ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                leading: Icon(
                  icon,
                  color: selected ? colors.goldAccent : colors.textSecondary,
                  size: 20,
                ),
                title: Text(
                  label,
                  style: TextStyle(
                    color: selected ? colors.goldAccent : colors.textPrimary,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.normal,
                  ),
                ),
                trailing: selected
                    ? Icon(LucideIcons.check,
                        color: colors.goldAccent, size: 18)
                    : null,
                onTap: () {
                  provider.setThemeMode(mode);
                  Navigator.pop(context);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  void _showLanguageDialog(BuildContext context, AppProvider provider) {
    final colors = context.appColors;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            'Choisir la langue',
            style: GoogleFonts.cormorantGaramond(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: colors.goldAccent,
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
                      color: selected ? colors.goldAccent : colors.textPrimary,
                      fontWeight:
                          selected ? FontWeight.w700 : FontWeight.normal,
                    ),
                  ),
                  trailing: selected
                      ? Icon(LucideIcons.check,
                          color: colors.goldAccent, size: 18)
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
