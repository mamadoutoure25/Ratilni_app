import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../controllers/app_provider.dart';
import '../../core/theme.dart';
import '../../core/api_client.dart';
import '../../models/hadith_model.dart';
import '../widgets/glass_box.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class HadithsScreen extends StatefulWidget {
  const HadithsScreen({super.key});

  @override
  State<HadithsScreen> createState() => _HadithsScreenState();
}

class _HadithsScreenState extends State<HadithsScreen> {
  final ApiClient _apiClient = ApiClient();
  List<Hadith> _hadiths = [];
  bool _isLoading = true;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadDefaultHadiths();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadDefaultHadiths() async {
    setState(() => _isLoading = true);
    try {
      final results =
          await _apiClient.getDetailedHadiths(['4560', '2962', '4494', '5833']);
      if (!mounted) return;
      setState(() {
        _hadiths = results;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      _showError('Erreur lors du chargement des Hadiths.');
    }
  }

  Future<void> _performSearch(String query) async {
    if (query.trim().isEmpty) {
      _loadDefaultHadiths();
      return;
    }

    setState(() => _isLoading = true);
    try {
      final results =
          await _apiClient.searchHadiths(query.trim(), languageCode: 'fr');
      if (!mounted) return;
      setState(() {
        _hadiths = results;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      _showError('Aucun résultat ou erreur de connexion.');
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.redAccent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasCurrentSurah = context.watch<AppProvider>().currentSurah != null;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: AmbientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                child: Text(
                  'Hadiths',
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.goldAccent,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
                child: GlassBox(
                  borderRadius: 20,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: TextField(
                    controller: _searchController,
                    style: const TextStyle(color: AppTheme.textPrimary),
                    cursorColor: AppTheme.goldAccent,
                    decoration: InputDecoration(
                      icon: const Icon(LucideIcons.search,
                          color: AppTheme.goldAccent, size: 19),
                      hintText: 'Rechercher un thème (ex: jeûne...)',
                      hintStyle: TextStyle(
                        color: AppTheme.textSecondary.withValues(alpha: 0.75),
                        fontSize: 14,
                      ),
                      border: InputBorder.none,
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(LucideIcons.x,
                                  color: AppTheme.textSecondary, size: 18),
                              onPressed: () {
                                _searchController.clear();
                                _loadDefaultHadiths();
                                FocusScope.of(context).unfocus();
                              },
                            )
                          : null,
                    ),
                    onSubmitted: _performSearch,
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ),
              Expanded(
                child: _isLoading
                    ? const Center(
                        child: CircularProgressIndicator(
                            color: AppTheme.goldAccent),
                      )
                    : _hadiths.isEmpty
                        ? Center(
                            child: Text(
                              'Aucun Hadith trouvé.',
                              style: TextStyle(
                                color: AppTheme.textSecondary
                                    .withValues(alpha: 0.8),
                              ),
                            ),
                          )
                        : ListView.separated(
                            physics: const BouncingScrollPhysics(),
                            padding: EdgeInsets.fromLTRB(
                              20,
                              10,
                              20,
                              hasCurrentSurah ? 185 : 115,
                            ),
                            itemCount: _hadiths.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 16),
                            itemBuilder: (context, index) {
                              final hadith = _hadiths[index];
                              return _buildHadithCard(hadith);
                            },
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHadithCard(Hadith hadith) {
    return GlassBox(
      borderRadius: 24,
      padding: const EdgeInsets.all(20),
      borderColor: AppTheme.goldBorder,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  hadith.title,
                  style: GoogleFonts.cormorantGaramond(
                    color: AppTheme.goldBright,
                    fontWeight: FontWeight.w700,
                    fontSize: 21,
                    height: 1.25,
                  ),
                ),
              ),
              if (hadith.grade.isNotEmpty) ...[
                const SizedBox(width: 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.goldAccent.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppTheme.goldBorder),
                  ),
                  child: Text(
                    hadith.grade,
                    style: const TextStyle(
                      color: AppTheme.goldAccent,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 14),
          Text(
            hadith.text,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 15,
              height: 1.6,
            ),
          ),
          if (hadith.attribution.isNotEmpty) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.surfaceElevated,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppTheme.borderSubtle),
              ),
              child: Text(
                hadith.attribution,
                style: TextStyle(
                  color: AppTheme.goldAccent.withValues(alpha: 0.9),
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
          if (hadith.explanation.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Divider(
                color: Colors.white.withValues(alpha: 0.08),
                height: 1,
              ),
            ),
            Row(
              children: [
                const Icon(LucideIcons.info,
                    color: AppTheme.goldAccent, size: 15),
                const SizedBox(width: 8),
                Text(
                  'Explication',
                  style: TextStyle(
                    color: AppTheme.textPrimary.withValues(alpha: 0.9),
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              hadith.explanation,
              style: TextStyle(
                color: AppTheme.textSecondary.withValues(alpha: 0.95),
                fontSize: 14,
                height: 1.55,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
