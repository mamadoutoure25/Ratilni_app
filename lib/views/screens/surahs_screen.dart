import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../controllers/app_provider.dart';
import '../../core/cover_helper.dart';
import '../../core/theme.dart';
import '../widgets/glass_box.dart';
import '../widgets/modern_cards.dart';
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
  bool _isGrid = true;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final colors = context.appColors;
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
      backgroundColor: colors.background,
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
                        icon: Icon(LucideIcons.chevronLeft,
                            color: colors.textPrimary),
                        onPressed: () => Navigator.pop(context),
                      ),
                    Expanded(
                      child: Text(
                        'Sourates',
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 34,
                          fontWeight: FontWeight.w700,
                          color: colors.goldAccent,
                        ),
                      ),
                    ),
                    if (!provider.isLoading) ...[
                      GestureDetector(
                        onTap: () => setState(() => _isGrid = !_isGrid),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: colors.cardColor,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: colors.borderSubtle),
                          ),
                          child: Icon(
                            _isGrid
                                ? LucideIcons.list
                                : LucideIcons.layoutGrid,
                            color: colors.goldAccent,
                            size: 17,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 7),
                        decoration: BoxDecoration(
                          color: colors.cardColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: colors.borderSubtle),
                        ),
                        child: Text(
                          '${surahs.length}',
                          style: TextStyle(
                            color: colors.goldAccent,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              _buildSearch(),
              _buildSegmentedTabs(),
              Expanded(
                child: provider.isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                            color: colors.goldAccent),
                      )
                    : surahs.isEmpty
                        ? _buildEmpty()
                        : _isGrid
                            ? GridView.builder(
                                physics: const BouncingScrollPhysics(),
                                itemCount: surahs.length,
                                padding: EdgeInsets.fromLTRB(
                                  20,
                                  12,
                                  20,
                                  canPop
                                      ? 32
                                      : (provider.currentSurah != null
                                          ? 170
                                          : 105),
                                ),
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: 0.96,
                                ),
                                itemBuilder: (context, index) => _buildGridCard(
                                    context, provider, surahs[index]),
                              )
                            : ListView.separated(
                                physics: const BouncingScrollPhysics(),
                                itemCount: surahs.length,
                                padding: EdgeInsets.fromLTRB(
                                  20,
                                  12,
                                  20,
                                  canPop
                                      ? 32
                                      : (provider.currentSurah != null
                                          ? 170
                                          : 105),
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
                  hintText: 'Nom ou numéro de sourate',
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

  Widget _buildSegmentedTabs() {
    final colors = context.appColors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 4),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: colors.surfaceElevated,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: colors.borderSubtle),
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
                    gradient: selected ? colors.goldGradient : null,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    _tabs[i],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      color: selected
                          ? colors.background
                          : colors.textSecondary,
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
            child: Icon(LucideIcons.searchX,
                size: 30, color: colors.textSecondary.withValues(alpha: 0.7)),
          ),
          const SizedBox(height: 16),
          Text(
            'Aucune sourate trouvée',
            style: TextStyle(
              color: colors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Essayez un autre nom ou un autre numéro.',
            style: TextStyle(color: colors.textSecondary, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildGridCard(
      BuildContext context, AppProvider provider, dynamic surah) {
    final isCurrent = provider.currentSurah?.id == surah.id;
    final cover = CoverHelper.getCoverForSurah(surah.id);

    return SurahBentoCard(
      surahId: surah.id,
      name: surah.name,
      isMakki: surah.isMakki,
      startPage: surah.startPage,
      coverAsset: cover,
      isCurrent: isCurrent,
      onTap: () {
        provider.playSurah(surah);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const PlayerScreen()),
        );
      },
    );
  }

  Widget _buildRow(BuildContext context, AppProvider provider, dynamic surah) {
    final isCurrent = provider.currentSurah?.id == surah.id;

    return SurahListCard(
      surahId: surah.id,
      name: surah.name,
      isMakki: surah.isMakki,
      startPage: surah.startPage,
      isCurrent: isCurrent,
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
