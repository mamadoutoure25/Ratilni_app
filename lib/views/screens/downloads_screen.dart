import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../controllers/app_provider.dart';
import '../../core/theme.dart';
import '../../core/cover_helper.dart';
import '../../services/download_service.dart';
import '../widgets/glass_box.dart';
import '../widgets/modern_cards.dart';
import 'player_screen.dart';

class DownloadsScreen extends StatefulWidget {
  const DownloadsScreen({super.key});

  @override
  State<DownloadsScreen> createState() => _DownloadsScreenState();
}

class _DownloadsScreenState extends State<DownloadsScreen> {
  final DownloadService _downloadService = DownloadService();
  List<DownloadItem> _downloads = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDownloads();
  }

  Future<void> _loadDownloads() async {
    final downloads = await _downloadService.getDownloads();
    if (mounted) {
      setState(() {
        _downloads = downloads;
        _isLoading = false;
      });
    }
  }

  Future<void> _confirmDelete(DownloadItem item) async {
    final colors = context.appColors;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Supprimer le téléchargement ?',
          style: GoogleFonts.cormorantGaramond(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: colors.textPrimary,
          ),
        ),
        content: Text(
          '${item.surahName} (${item.reciterName}) ne sera plus disponible hors ligne.',
          style: TextStyle(color: colors.textSecondary, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Annuler',
                style: TextStyle(color: colors.textSecondary)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Supprimer',
                style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _deleteDownload(item);
    }
  }

  Future<void> _deleteDownload(DownloadItem item) async {
    await _downloadService.deleteDownload(item.surahId, item.reciterId);
    await _loadDownloads();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${item.surahName} supprimée.'),
        ),
      );
    }
  }

  Future<void> _play(DownloadItem item) async {
    final provider = context.read<AppProvider>();
    if (provider.surahs.isEmpty) return;

    final surah = provider.surahs.firstWhere(
      (s) => s.id == item.surahId,
      orElse: () => provider.surahs.first,
    );

    await provider.playSurah(surah);
    if (mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const PlayerScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      backgroundColor: colors.background,
      body: AmbientBackground(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 12, 24, 8),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(LucideIcons.chevronLeft,
                          color: colors.textPrimary),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Text(
                        'Hors-ligne',
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                          color: colors.goldAccent,
                        ),
                      ),
                    ),
                    if (!_isLoading && _downloads.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: colors.cardColor,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: colors.borderSubtle),
                        ),
                        child: Text(
                          '${_downloads.length}',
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
                child: _isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                            color: colors.goldAccent),
                      )
                    : _downloads.isEmpty
                        ? _buildEmptyState()
                        : _buildList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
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
              child: Icon(LucideIcons.downloadCloud,
                  size: 36, color: colors.goldAccent),
            ),
            const SizedBox(height: 24),
            Text(
              'Aucune sourate téléchargée',
              textAlign: TextAlign.center,
              style: GoogleFonts.cormorantGaramond(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: colors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Téléchargez des sourates depuis le lecteur pour les écouter sans connexion.',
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

  Widget _buildList() {
    return GridView.builder(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 0.78,
      ),
      itemCount: _downloads.length,
      itemBuilder: (context, index) => _buildCard(_downloads[index]),
    );
  }

  Widget _buildCard(DownloadItem item) {
    final colors = context.appColors;
    final cover =
        CoverHelper.getCoverForSurah(item.surahId) ?? 'assets/images/fond.png';
    final isCurrent =
        context.watch<AppProvider>().currentSurah?.id == item.surahId;

    return SurahGridCard(
      surahId: item.surahId,
      title: item.surahName,
      subtitle: item.reciterName,
      badgeText: 'Hors-ligne',
      badgeColor: colors.emeraldAccent,
      coverAsset: cover,
      isPlaying: isCurrent,
      actionIcon: LucideIcons.trash2,
      actionColor: Colors.white,
      onActionTap: () => _confirmDelete(item),
      onTap: () => _play(item),
    );
  }
}
