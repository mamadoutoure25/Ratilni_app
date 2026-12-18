import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../controllers/app_provider.dart';
import '../../core/theme.dart';
import '../../core/api_client.dart';
import '../../models/hadith_model.dart';
import '../widgets/glass_box.dart';
import '../widgets/modern_cards.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../utils/l10n/app_localizations.dart';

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
      _showError(AppLocalizations.of(context)!.hadithsLoadError);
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
      _showError(AppLocalizations.of(context)!.hadithsSearchError);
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
    final loc = AppLocalizations.of(context)!;
    final hasCurrentSurah = context.watch<AppProvider>().currentSurah != null;
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      body: AmbientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                child: Text(
                  loc.navHadiths,
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                    color: colors.goldAccent,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
                child: SurfaceCard(
                  borderRadius: 20,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: TextField(
                    controller: _searchController,
                    style: TextStyle(color: colors.textPrimary),
                    cursorColor: colors.goldAccent,
                    decoration: InputDecoration(
                      icon: Icon(LucideIcons.search,
                          color: colors.goldAccent, size: 19),
                      hintText: loc.searchHadithHint,
                      hintStyle: TextStyle(
                        color: colors.textSecondary.withValues(alpha: 0.75),
                        fontSize: 14,
                      ),
                      border: InputBorder.none,
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: Icon(LucideIcons.x,
                                  color: colors.textSecondary, size: 18),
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
                    ? Center(
                        child: CircularProgressIndicator(
                            color: colors.goldAccent),
                      )
                    : _hadiths.isEmpty
                        ? Center(
                            child: Text(
                              loc.noHadithFound,
                              style: TextStyle(
                                color: colors.textSecondary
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
    final loc = AppLocalizations.of(context)!;
    final colors = context.appColors;
    return SurfaceCard(
      borderRadius: 26,
      highlighted: true,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (hadith.grade.isNotEmpty)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: colors.emeraldAccent.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: colors.emeraldAccent.withValues(alpha: 0.28),
                    ),
                  ),
                  child: Text(
                    hadith.grade,
                    style: TextStyle(
                      color: colors.emeraldAccent,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              const Spacer(),
              IconButton(
                visualDensity: VisualDensity.compact,
                tooltip: loc.copyHadithTooltip,
                icon: Icon(
                  LucideIcons.copy,
                  size: 17,
                  color: colors.textSecondary,
                ),
                onPressed: () {
                  Clipboard.setData(
                    ClipboardData(text: '${hadith.title}\n\n${hadith.text}'),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(loc.hadithCopiedSnack)),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            hadith.title,
            style: GoogleFonts.cormorantGaramond(
              color: colors.goldBright,
              fontWeight: FontWeight.w700,
              fontSize: 22,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 14),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  width: 3,
                  decoration: BoxDecoration(
                    gradient: colors.goldGradient,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    hadith.text,
                    style: TextStyle(
                      color: colors.textPrimary,
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (hadith.attribution.isNotEmpty) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: colors.surfaceElevated,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: colors.borderSubtle),
              ),
              child: Text(
                hadith.attribution,
                style: TextStyle(
                  color: colors.goldAccent.withValues(alpha: 0.9),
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
                color: colors.textPrimary.withValues(alpha: 0.08),
                height: 1,
              ),
            ),
            Row(
              children: [
                Icon(LucideIcons.info, color: colors.goldAccent, size: 15),
                const SizedBox(width: 8),
                Text(
                  loc.explanationLabel,
                  style: TextStyle(
                    color: colors.textPrimary.withValues(alpha: 0.9),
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
                color: colors.textSecondary.withValues(alpha: 0.95),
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
