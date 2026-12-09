import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../controllers/app_provider.dart';
import '../../core/theme.dart';
import '../widgets/glass_box.dart';
import 'player_screen.dart';

class SurahsScreen extends StatefulWidget {
  const SurahsScreen({super.key});

  @override
  State<SurahsScreen> createState() => _SurahsScreenState();
}

class _SurahsScreenState extends State<SurahsScreen> {
  static const _tabs = ['Toutes', 'Mekkoises', 'Médinoises'];

  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int _selectedTabIndex = 0;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final query = _searchQuery.trim().toLowerCase();

    final surahs = provider.surahs.where((s) {
      final matchesSearch =
          s.name.toLowerCase().contains(query) || s.id.toString() == query;
      if (_selectedTabIndex == 1) return matchesSearch && s.isMakki;
      if (_selectedTabIndex == 2) return matchesSearch && !s.isMakki;
      return matchesSearch;
    }).toList();

    final canPop = Navigator.of(context).canPop();

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: AmbientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: EdgeInsets.fromLTRB(canPop ? 8 : 24, 12, 24, 0),
                child: Row(
                  children: [
                    if (canPop)
                      IconButton(
                        icon: const Icon(LucideIcons.chevronLeft,
                            color: AppTheme.textPrimary),
                        onPressed: () => Navigator.pop(context),
                      ),
                    Expanded(
                      child: Text(
                        'Sourates',
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 34,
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
                          '${surahs.length}',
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
              _buildSegmentedTabs(),
              Expanded(
                child: provider.isLoading
                    ? const Center(
                        child: CircularProgressIndicator(
                            color: AppTheme.goldAccent),
                      )
                    : surahs.isEmpty
                        ? _buildEmpty()
                        : ListView.separated(
                            physics: const BouncingScrollPhysics(),
                            itemCount: surahs.length,
                            padding: EdgeInsets.fromLTRB(
                              20,
                              12,
                              20,
                              canPop
                                  ? 32
                                  : (provider.currentSurah != null ? 185 : 115),
                            ),
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) =>
                                _buildRow(context, provider, surahs[index]),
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
                  hintText: 'Nom ou numéro de sourate',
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

  Widget _buildSegmentedTabs() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 4),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppTheme.surfaceElevated,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppTheme.borderSubtle),
        ),
        child: Row(
          children: List.generate(_tabs.length, (i) {
            final selected = _selectedTabIndex == i;
            return Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => setState(() => _selectedTabIndex = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    gradient: selected ? AppTheme.goldGradient : null,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    _tabs[i],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      color: selected
                          ? AppTheme.background
                          : AppTheme.textSecondary,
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

  Widget _buildEmpty() {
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
            'Aucune sourate trouvée',
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Essayez un autre nom ou un autre numéro.',
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(BuildContext context, AppProvider provider, dynamic surah) {
    final isCurrent = provider.currentSurah?.id == surah.id;
    final place = surah.isMakki ? 'Mekkoise' : 'Médinoise';

    return GlassBox(
      borderRadius: 20,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      color: isCurrent
          ? AppTheme.cardColorLight.withValues(alpha: 0.85)
          : AppTheme.cardColor.withValues(alpha: 0.65),
      borderColor: isCurrent ? AppTheme.goldBorder : AppTheme.borderSubtle,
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
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: isCurrent ? AppTheme.goldGradient : null,
              color: isCurrent ? null : AppTheme.surfaceElevated,
              borderRadius: BorderRadius.circular(14),
              border: isCurrent
                  ? null
                  : Border.all(color: AppTheme.goldAccent.withValues(alpha: 0.2)),
            ),
            child: Text(
              surah.id.toString(),
              style: TextStyle(
                color: isCurrent ? AppTheme.background : AppTheme.goldAccent,
                fontWeight: FontWeight.w700,
                fontSize: 14,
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
                  style: TextStyle(
                    color:
                        isCurrent ? AppTheme.goldBright : AppTheme.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppTheme.goldAccent.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        place,
                        style: const TextStyle(
                          color: AppTheme.goldAccent,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Page ${surah.startPage}',
                      style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isCurrent
                  ? AppTheme.goldAccent.withValues(alpha: 0.16)
                  : AppTheme.surfaceElevated,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isCurrent ? LucideIcons.audioLines : LucideIcons.play,
              color: AppTheme.goldAccent,
              size: 16,
            ),
          ),
        ],
      ),
    );
  }
}
