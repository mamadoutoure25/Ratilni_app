import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../controllers/app_provider.dart';
import '../../core/theme.dart';
import '../widgets/glass_box.dart';

enum FilterType { surah, rewaya, language }

class RecitersScreen extends StatefulWidget {
  const RecitersScreen({super.key});

  @override
  State<RecitersScreen> createState() => _RecitersScreenState();
}

class _RecitersScreenState extends State<RecitersScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final query = _searchQuery.trim().toLowerCase();
    final reciters = provider.reciters
        .where((r) => r.name.toLowerCase().contains(query))
        .toList();

    final hasFilters = provider.selectedSurahFilter != null ||
        provider.selectedRewayaFilter != null ||
        provider.selectedLanguageFilter != null;

    return Scaffold(
      backgroundColor: AppTheme.background,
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
                      icon: const Icon(LucideIcons.chevronLeft,
                          color: AppTheme.textPrimary),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Text(
                        'Récitateurs',
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.goldAccent,
                        ),
                      ),
                    ),
                    if (!provider.isLoading)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppTheme.cardColor,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppTheme.borderSubtle),
                        ),
                        child: Text(
                          '${reciters.length}',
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
              _buildSearch(),
              _buildFilters(provider, hasFilters),
              const SizedBox(height: 8),
              Expanded(
                child: provider.isLoading
                    ? const Center(
                        child: CircularProgressIndicator(
                            color: AppTheme.goldAccent),
                      )
                    : reciters.isEmpty
                        ? _buildEmpty(hasFilters, provider)
                        : ListView.separated(
                            physics: const BouncingScrollPhysics(),
                            itemCount: reciters.length,
                            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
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
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
      child: GlassBox(
        borderRadius: 20,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Row(
          children: [
            const Icon(LucideIcons.search,
                color: AppTheme.goldAccent, size: 19),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: _searchController,
                onChanged: (v) => setState(() => _searchQuery = v),
                style:
                    const TextStyle(color: AppTheme.textPrimary, fontSize: 15),
                cursorColor: AppTheme.goldAccent,
                decoration: InputDecoration(
                  hintText: 'Rechercher un récitateur',
                  hintStyle: TextStyle(
                    color: AppTheme.textSecondary.withValues(alpha: 0.8),
                    fontSize: 14,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
            if (_searchQuery.isNotEmpty)
              IconButton(
                icon: const Icon(LucideIcons.x,
                    color: AppTheme.textSecondary, size: 18),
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
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
      child: Row(
        children: [
          _buildFilterChip(
            icon: LucideIcons.bookOpen,
            label: provider.selectedSurahFilter?.name ?? 'Sourate',
            isActive: provider.selectedSurahFilter != null,
            onTap: () => _showFilterSheet(context, FilterType.surah, provider),
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            icon: LucideIcons.audioLines,
            label: provider.selectedRewayaFilter?.name ?? 'Lecture',
            isActive: provider.selectedRewayaFilter != null,
            onTap: () => _showFilterSheet(context, FilterType.rewaya, provider),
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            icon: LucideIcons.globe,
            label: provider.selectedLanguageFilter?.native ?? 'Langue',
            isActive: provider.selectedLanguageFilter != null,
            onTap: () =>
                _showFilterSheet(context, FilterType.language, provider),
          ),
          if (hasFilters) ...[
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () => provider.setReciterFilters(clear: true),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                decoration: BoxDecoration(
                  color: Colors.redAccent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                  border:
                      Border.all(color: Colors.redAccent.withValues(alpha: 0.3)),
                ),
                child: const Row(
                  children: [
                    Icon(LucideIcons.x, size: 14, color: Colors.redAccent),
                    SizedBox(width: 4),
                    Text(
                      'Effacer',
                      style: TextStyle(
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
    required VoidCallback onTap,
  }) {
    final color = isActive ? AppTheme.background : AppTheme.textSecondary;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          gradient: isActive ? AppTheme.goldGradient : null,
          color: isActive ? null : AppTheme.cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isActive ? Colors.transparent : AppTheme.borderSubtle,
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
            const SizedBox(width: 4),
            Icon(LucideIcons.chevronDown, size: 14, color: color),
          ],
        ),
      ),
    );
  }

  Widget _buildEmpty(bool hasFilters, AppProvider provider) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.cardColor,
              border: Border.all(color: AppTheme.borderSubtle),
            ),
            child: Icon(LucideIcons.searchX,
                size: 30, color: AppTheme.textSecondary.withValues(alpha: 0.7)),
          ),
          const SizedBox(height: 16),
          const Text(
            'Aucun récitateur trouvé',
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (hasFilters) ...[
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => provider.setReciterFilters(clear: true),
              child: const Text(
                'Effacer les filtres',
                style: TextStyle(color: AppTheme.goldAccent),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRow(AppProvider provider, dynamic reciter) {
    final isSelected = provider.currentReciter?.id == reciter.id;
    final total =
        reciter.moshaf.isNotEmpty ? reciter.moshaf.first.surahTotal : 114;

    return GlassBox(
      borderRadius: 22,
      padding: const EdgeInsets.all(14),
      color: isSelected
          ? AppTheme.cardColorLight.withValues(alpha: 0.85)
          : AppTheme.cardColor.withValues(alpha: 0.65),
      borderColor: isSelected ? AppTheme.goldBorder : AppTheme.borderSubtle,
      onTap: () => provider.setReciter(reciter),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: isSelected ? AppTheme.goldGradient : null,
              color: isSelected ? null : AppTheme.surfaceElevated,
              borderRadius: BorderRadius.circular(16),
              border: isSelected
                  ? null
                  : Border.all(color: AppTheme.goldAccent.withValues(alpha: 0.25)),
            ),
            child: Text(
              reciter.name.isNotEmpty ? reciter.name[0].toUpperCase() : 'R',
              style: GoogleFonts.cormorantGaramond(
                color: isSelected ? AppTheme.background : AppTheme.goldAccent,
                fontWeight: FontWeight.w700,
                fontSize: 24,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reciter.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color:
                        isSelected ? AppTheme.goldBright : AppTheme.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$total sourates disponibles',
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          if (isSelected)
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                gradient: AppTheme.goldGradient,
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.check,
                  color: AppTheme.background, size: 17),
            ),
        ],
      ),
    );
  }

  void _showFilterSheet(
      BuildContext context, FilterType type, AppProvider provider) {
    List items = [];
    String title = '';

    if (type == FilterType.surah) {
      items = provider.surahs;
      title = 'Choisir une sourate';
    } else if (type == FilterType.rewaya) {
      items = provider.riwayat;
      title = 'Choisir une lecture (rewaya)';
    } else if (type == FilterType.language) {
      items = provider.languages;
      title = 'Choisir une langue';
    }

    if (items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Aucun élément disponible pour ce filtre.')),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surfaceElevated,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        side: BorderSide(color: AppTheme.borderSubtle),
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
                  color: AppTheme.textSecondary.withValues(alpha: 0.4),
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
                      color: AppTheme.goldAccent,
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
                              ? AppTheme.goldAccent
                              : AppTheme.textPrimary,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      trailing: isSelected
                          ? const Icon(LucideIcons.check,
                              color: AppTheme.goldAccent)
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
