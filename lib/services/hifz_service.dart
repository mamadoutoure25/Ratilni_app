import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class HifzVerseEntry {
  final int surahId;
  final int verseNumber;
  final int level; // SRS interval step: 0=1d, 1=3d, 2=7d, 3=14d, 4=30d
  final int nextReviewMs;

  const HifzVerseEntry({
    required this.surahId,
    required this.verseNumber,
    required this.level,
    required this.nextReviewMs,
  });

  String get key => '$surahId:$verseNumber';

  bool get isDue => DateTime.now().millisecondsSinceEpoch >= nextReviewMs;

  Map<String, dynamic> toJson() => {
        'surahId': surahId,
        'verseNumber': verseNumber,
        'level': level,
        'nextReviewMs': nextReviewMs,
      };

  factory HifzVerseEntry.fromJson(Map<String, dynamic> json) {
    return HifzVerseEntry(
      surahId: json['surahId'] as int? ?? 1,
      verseNumber: json['verseNumber'] as int? ?? 1,
      level: json['level'] as int? ?? 0,
      nextReviewMs: json['nextReviewMs'] as int? ?? 0,
    );
  }
}

/// Manages Spaced Repetition (SRS) memorization progress in SharedPreferences.
class HifzService {
  static const String _storageKey = 'hifz_srs_entries_v1';
  static const List<int> _intervalDays = [1, 3, 7, 14, 30];

  HifzService._();
  static final HifzService instance = HifzService._();

  Map<String, HifzVerseEntry> _entries = {};
  bool _loaded = false;

  Future<void> load() async {
    if (_loaded) return;
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw != null && raw.isNotEmpty) {
      try {
        final Map<String, dynamic> decoded = jsonDecode(raw);
        _entries = decoded.map(
          (k, v) => MapEntry(k, HifzVerseEntry.fromJson(v as Map<String, dynamic>)),
        );
      } catch (_) {
        _entries = {};
      }
    }
    _loaded = true;
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(
      _entries.map((k, v) => MapEntry(k, v.toJson())),
    );
    await prefs.setString(_storageKey, encoded);
  }

  bool isMemorized(int surahId, int verseNumber) {
    return _entries.containsKey('$surahId:$verseNumber');
  }

  HifzVerseEntry? getEntry(int surahId, int verseNumber) {
    return _entries['$surahId:$verseNumber'];
  }

  List<HifzVerseEntry> get allEntries => _entries.values.toList();

  List<HifzVerseEntry> get dueEntries {
    final list = _entries.values.where((e) => e.isDue).toList();
    list.sort((a, b) => a.nextReviewMs.compareTo(b.nextReviewMs));
    return list;
  }

  int memorizedCountForSurah(int surahId) {
    return _entries.values.where((e) => e.surahId == surahId).length;
  }

  /// Marks a verse as memorized or advances its SRS review interval.
  Future<void> markMemorized(int surahId, int verseNumber) async {
    await load();
    final key = '$surahId:$verseNumber';
    final existing = _entries[key];
    final nextLevel = existing == null
        ? 0
        : (existing.level + 1).clamp(0, _intervalDays.length - 1);
    final days = _intervalDays[nextLevel];
    final nextMs = DateTime.now()
        .add(Duration(days: days))
        .millisecondsSinceEpoch;

    _entries[key] = HifzVerseEntry(
      surahId: surahId,
      verseNumber: verseNumber,
      level: nextLevel,
      nextReviewMs: nextMs,
    );
    await _save();
  }

  /// Resets the SRS interval to 1 day when the user needs more review.
  Future<void> markNeedsReview(int surahId, int verseNumber) async {
    await load();
    final key = '$surahId:$verseNumber';
    final nextMs = DateTime.now()
        .add(const Duration(hours: 12))
        .millisecondsSinceEpoch;

    _entries[key] = HifzVerseEntry(
      surahId: surahId,
      verseNumber: verseNumber,
      level: 0,
      nextReviewMs: nextMs,
    );
    await _save();
  }

  Future<void> removeMemorized(int surahId, int verseNumber) async {
    await load();
    _entries.remove('$surahId:$verseNumber');
    await _save();
  }
}
