import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../controllers/app_provider.dart';
import '../../core/theme.dart';
import '../widgets/glass_box.dart';
import '../widgets/modern_cards.dart';
import '../../utils/l10n/app_localizations.dart';

enum FilterType { surah, rewaya, language }

class RecitersScreen extends StatefulWidget {
  const RecitersScreen({super.key});

  @override
  State<RecitersScreen> createState() => _RecitersScreenState();
}

class _RecitersScreenState extends State<RecitersScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  bool _onlyFavorites = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final provider = context.watch<AppProvider>();
    final colors = context.appColors;
    final query = _searchQuery.trim().toLowerCase();
    final reciters = provider.reciters
        .where((r) =>
            r.name.toLowerCase().contains(query) &&
            (!_onlyFavorites || provider.isFavoriteReciter(r.id)))
        .toList();

    final hasFilters = _onlyFavorites ||
        provider.selectedSurahFilter != null ||
        provider.selectedRewayaFilter != null ||
        provider.selectedLanguageFilter != null;

    return Scaffold(
      backgroundColor: colors.background,
      body: AmbientBackground(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 12, 24, 0),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(LucideIcons.chevronLeft,
                          color: colors.textPrimary),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Text(
                        loc.recitersTitle,
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                          color: colors.goldAccent,
                        ),
                      ),
                    ),
                    if (!provider.isLoading)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: colors.cardColor,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: colors.borderSubtle),
                        ),
                        child: Text(
                          '${reciters.length}',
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
              _buildSearch(),
              _buildFilters(provider, hasFilters),
              const SizedBox(height: 8),
              Expanded(
                child: provider.isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                            color: colors.goldAccent),
                      )
                    : reciters.isEmpty
                        ? _buildEmpty(hasFilters, provider)
                        : GridView.builder(
                            physics: const BouncingScrollPhysics(),
                            itemCount: reciters.length,
                            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 1.05,
                            ),
                            itemBuilder: (context, index) =>
                                _buildRow(provider, reciters[index]),
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearch() {
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
      child: SurfaceCard(
        borderRadius: 20,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Row(
          children: [
            Icon(LucideIcons.search, color: colors.goldAccent, size: 19),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: _searchController,
                onChanged: (v) => setState(() => _searchQuery = v),
                style: TextStyle(color: colors.textPrimary, fontSize: 15),
                cursorColor: colors.goldAccent,
                decoration: InputDecoration(
                  hintText: loc.searchReciterHint,
                  hintStyle: TextStyle(
                    color: colors.textSecondary.withValues(alpha: 0.8),
                    fontSize: 14,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
            if (_searchQuery.isNotEmpty)
              IconButton(
                icon: Icon(LucideIcons.x,
                    color: colors.textSecondary, size: 18),
                onPressed: () {
                  _searchController.clear();
                  setState(() => _searchQuery = '');
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilters(AppProvider provider, bool hasFilters) {
    final loc = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
      child: Row(
        children: [
          _buildFilterChip(
            icon: LucideIcons.heart,
            label: loc.navFavorites,
            isActive: _onlyFavorites,
            showArrow: false,
            onTap: () => setState(() => _onlyFavorites = !_onlyFavorites),
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            icon: LucideIcons.bookOpen,
            label: provider.selectedSurahFilter?.name ?? loc.surahFilterLabel,
            isActive: provider.selectedSurahFilter != null,
            onTap: () => _showFilterSheet(context, FilterType.surah, provider),
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            icon: LucideIcons.audioLines,
            label: provider.selectedRewayaFilter?.name ?? loc.rewayaFilterLabel,
            isActive: provider.selectedRewayaFilter != null,
            onTap: () => _showFilterSheet(context, FilterType.rewaya, provider),
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            icon: LucideIcons.globe,
            label: provider.selectedLanguageFilter?.native ?? loc.languageTitle,
            isActive: provider.selectedLanguageFilter != null,
            onTap: () =>
                _showFilterSheet(context, FilterType.language, provider),
          ),
          if (hasFilters) ...[
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () {
                setState(() => _onlyFavorites = false);
                provider.setReciterFilters(clear: true);
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                decoration: BoxDecoration(
                  color: Colors.redAccent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                  border:
                      Border.all(color: Colors.redAccent.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(LucideIcons.x, size: 14, color: Colors.redAccent),
                    const SizedBox(width: 4),
                    Text(
                      loc.clearTooltip,
                      style: const TextStyle(
                        color: Colors.redAccent,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required IconData icon,
    required String label,
    required bool isActive,
    bool showArrow = true,
    required VoidCallback onTap,
  }) {
    final colors = context.appColors;
    final color = isActive ? colors.background : colors.textSecondary;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          gradient: isActive ? colors.goldGradient : null,
          color: isActive ? null : colors.cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isActive ? Colors.transparent : colors.borderSubtle,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 13,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
            if (showArrow) ...[
              const SizedBox(width: 4),
              Icon(LucideIcons.chevronDown, size: 14, color: color),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEmpty(bool hasFilters, AppProvider provider) {
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.cardColor,
              border: Border.all(color: colors.borderSubtle),
            ),
            child: Icon(
              _onlyFavorites ? LucideIcons.heart : LucideIcons.searchX,
              size: 30,
              color: colors.textSecondary.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _onlyFavorites
                ? loc.noFavoriteReciterTitle
                : loc.noReciterFound,
            style: TextStyle(
              color: colors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (hasFilters) ...[
            const SizedBox(height: 12),
            TextButton(
              onPressed: () {
                setState(() => _onlyFavorites = false);
                provider.setReciterFilters(clear: true);
              },
              child: Text(
                loc.clearFilters,
                style: TextStyle(color: colors.goldAccent),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRow(AppProvider provider, dynamic reciter) {
    final isSelected = provider.currentReciter?.id == reciter.id;
    final isFav = provider.isFavoriteReciter(reciter.id);
    final total =
        reciter.moshaf.isNotEmpty ? reciter.moshaf.first.surahTotal : 114;

    return ReciterGridCard(
      name: reciter.name,
      surahTotal: total,
      isSelected: isSelected,
      isFavorite: isFav,
      onFavoriteTap: () => provider.toggleFavoriteReciter(reciter.id),
      onTap: () => provider.setReciter(reciter),
    );
  }

  void _showFilterSheet(
      BuildContext context, FilterType type, AppProvider provider) {
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    List items = [];
    String title = '';

    if (type == FilterType.surah) {
      items = provider.surahs;
      title = loc.chooseSurahTitle;
    } else if (type == FilterType.rewaya) {
      items = provider.riwayat;
      title = loc.chooseRewayaTitle;
    } else if (type == FilterType.language) {
      items = provider.languages;
      title = loc.chooseLanguageTitle;
    }

    if (items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(loc.noFilterItemsAvailable)),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: colors.surfaceElevated,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        side: BorderSide(color: colors.borderSubtle),
      ),
      builder: (context) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.7,
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: colors.textSecondary.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    title,
                    style: GoogleFonts.cormorantGaramond(
                      color: colors.goldAccent,
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: items.length,
                  padding: const EdgeInsets.only(bottom: 24),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    String name = '';
                    bool isSelected = false;

                    if (type == FilterType.surah) {
                      name = item.name;
                      isSelected = provider.selectedSurahFilter?.id == item.id;
                    } else if (type == FilterType.rewaya) {
                      name = item.name;
                      isSelected =
                          provider.selectedRewayaFilter?.id == item.id;
                    } else if (type == FilterType.language) {
                      name = item.native;
                      isSelected =
                          provider.selectedLanguageFilter?.locale == item.locale;
                    }

                    return ListTile(
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 24),
                      title: Text(
                        name,
                        style: TextStyle(
                          color: isSelected
                              ? colors.goldAccent
                              : colors.textPrimary,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      trailing: isSelected
                          ? Icon(LucideIcons.check, color: colors.goldAccent)
                          : null,
                      onTap: () {
                        Navigator.pop(context);
                        if (type == FilterType.surah) {
                          provider.setReciterFilters(
                            sura: item,
                            rewaya: provider.selectedRewayaFilter,
                            language: provider.selectedLanguageFilter,
                          );
                        } else if (type == FilterType.rewaya) {
                          provider.setReciterFilters(
                            rewaya: item,
                            sura: provider.selectedSurahFilter,
                            language: provider.selectedLanguageFilter,
                          );
                        } else if (type == FilterType.language) {
                          provider.setReciterFilters(
                            language: item,
                            sura: provider.selectedSurahFilter,
                            rewaya: provider.selectedRewayaFilter,
                          );
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
