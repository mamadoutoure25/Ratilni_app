import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/surah_model.dart';
import '../models/reciter_model.dart';
import '../models/language_model.dart';
import '../models/rewaya_model.dart';
import '../models/hadith_model.dart';

class ApiClient {
  static const String baseUrl = 'https://mp3quran.net/api/v3';
  static const String jalootBaseUrl = 'https://api.jaloot.org/v2';

  static const String _jalootApiKey =
      String.fromEnvironment('JALOOT_API_KEY');
  static const String _jalootApiSecret =
      String.fromEnvironment('JALOOT_API_SECRET');

  static bool get hasJalootCredentials =>
      _jalootApiKey.isNotEmpty && _jalootApiSecret.isNotEmpty;

  Map<String, String> get _jalootHeaders => {
        'X-API-Key': _jalootApiKey,
        'X-API-Secret': _jalootApiSecret,
        'Accept': 'application/json',
      };

  Future<List<Language>> getLanguages() async {
    final response = await http.get(Uri.parse('$baseUrl/languages'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List languages = data['language'];
      return languages.map((e) => Language.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load languages');
    }
  }

  Future<List<Surah>> getSurahs(String language) async {
    final response = await http.get(Uri.parse('$baseUrl/suwar?language=$language'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List suwar = data['suwar'];
      return suwar.map((e) => Surah.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load surahs');
    }
  }

  Future<List<Rewaya>> getRiwayat(String language) async {
    final response = await http.get(Uri.parse('$baseUrl/riwayat?language=$language'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List riwayat = data['riwayat'];
      return riwayat.map((e) => Rewaya.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load riwayat');
    }
  }

  Future<List<Reciter>> getReciters(String language, {int? sura, int? rewaya}) async {
    String url = '$baseUrl/reciters?language=$language';
    if (sura != null) url += '&sura=$sura';
    if (rewaya != null) url += '&rewaya=$rewaya';
    
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List reciters = data['reciters'];
      return reciters.map((e) => Reciter.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load reciters');
    }
  }

  Future<List<Map<String, String>>> getSurahLyrics(int surahId) async {
    // Al Quran Cloud API pour récupérer arabe, phonétique et français
    final responses = await Future.wait([
      http.get(Uri.parse('https://api.alquran.cloud/v1/surah/$surahId/quran-uthmani')),
      http.get(Uri.parse('https://api.alquran.cloud/v1/surah/$surahId/en.transliteration')),
      http.get(Uri.parse('https://api.alquran.cloud/v1/surah/$surahId/fr.hamidullah')),
    ]);

    if (responses[0].statusCode == 200 && responses[1].statusCode == 200 && responses[2].statusCode == 200) {
      final arabicData = json.decode(responses[0].body)['data']['ayahs'] as List;
      final phoneticData = json.decode(responses[1].body)['data']['ayahs'] as List;
      final frenchData = json.decode(responses[2].body)['data']['ayahs'] as List;

      List<Map<String, String>> verses = [];
      for (int i = 0; i < arabicData.length; i++) {
        verses.add({
          'ar': arabicData[i]['text'],
          'ph': phoneticData[i]['text'],
          'fr': frenchData[i]['text'],
        });
      }
      return verses;
    } else {
      throw Exception('Erreur lors de la récupération des paroles');
    }
  }

  List<dynamic>? _timingReadsCache;

  Future<List<Map<String, dynamic>>?> getAyatTiming(String serverUrl, int surahId) async {
    try {
      if (_timingReadsCache == null) {
        final response = await http.get(Uri.parse('https://mp3quran.net/api/v3/ayat_timing/reads'));
        if (response.statusCode == 200) {
          _timingReadsCache = json.decode(response.body) as List<dynamic>;
        } else {
          return null;
        }
      }

      final normalizedServer = serverUrl.replaceAll(RegExp(r'/$'), '');
      
      var read = _timingReadsCache!.cast<Map<String, dynamic>>().firstWhere(
        (r) => (r['folder_url'] as String).replaceAll(RegExp(r'/$'), '') == normalizedServer,
        orElse: () => <String, dynamic>{}, // Return empty map if not found
      );

      if (read.isEmpty) return null; // Pas de timing pour ce récitateur

      final readId = read['id'];
      final timingResponse = await http.get(Uri.parse('https://mp3quran.net/api/v3/ayat_timing?read=$readId&surah=$surahId'));
      
      if (timingResponse.statusCode == 200) {
        final timingsData = json.decode(timingResponse.body) as List<dynamic>;
        return timingsData.cast<Map<String, dynamic>>();
      }
      return null;
    } catch (e) {
      return null;
    }
  }

// Méthode pour rechercher des Hadiths par mot-clé
// Méthode pour rechercher des Hadiths par mot-clé AVEC détails
  Future<List<Hadith>> searchHadiths(String phrase, {String languageCode = 'fr'}) async {
    // 1. On lance la recherche classique
    final searchUrl = Uri.parse(
        'https://hadeethenc.com/api/v1/hadeeths/search/?phrase=$phrase&language=$languageCode');

    final searchResponse = await http.get(searchUrl);

    if (searchResponse.statusCode == 200) {
      final List searchData = jsonDecode(searchResponse.body);

      // Si la recherche ne donne rien, on retourne une liste vide
      if (searchData.isEmpty) return [];

      // 2. On extrait les IDs des résultats (on limite aux 20 premiers pour ne pas bloquer l'API)
      final List<String> ids = searchData.take(20).map((e) => e['id'].toString()).toList();

      // 3. On utilise notre autre méthode pour récupérer les détails de ces IDs précis
      return await getDetailedHadiths(ids, languageCode: languageCode);
    } else {
      throw Exception('Impossible de charger les résultats de recherche');
    }
  }

  Future<List<Hadith>> getDetailedHadiths(List<String> ids, {String languageCode = 'fr'}) async {
    // Transforme la liste d'IDs en chaîne séparée par des virgules (ex: "2962,4560")
    final idsParam = ids.join(',');
    final url = Uri.parse(
        'https://hadeethenc.com/api/v1/hadeeths/multiple/?language=$languageCode&ids=$idsParam');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Hadith.fromJson(e)).toList();
    } else {
      throw Exception('Impossible de charger les détails des Hadiths');
    }
  }

  static final Map<String, Map<int, String>> _tafsirCache = {};

  /// Récupère le Tafsir d'une sourate (numéro de verset -> texte) via spa5k/tafsir_api.
  Future<Map<int, String>> getSurahTafsir(
    int surahId, {
    String editionSlug = 'french-mokhtasar',
  }) async {
    final cacheKey = '$editionSlug:$surahId';
    if (_tafsirCache.containsKey(cacheKey)) {
      return _tafsirCache[cacheKey]!;
    }

    final url = Uri.parse(
      'https://cdn.jsdelivr.net/gh/spa5k/tafsir_api@main/tafsir/$editionSlug/$surahId.json',
    );
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Impossible de charger le Tafsir');
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    final List items = decoded is List
        ? decoded
        : (decoded is Map && decoded['ayahs'] is List)
            ? decoded['ayahs'] as List
            : const [];

    final htmlTags = RegExp(r'<[^>]*>');
    final Map<int, String> result = {};
    for (final item in items) {
      if (item is Map) {
        final ayah = item['ayah'] is int
            ? item['ayah'] as int
            : int.tryParse(item['ayah']?.toString() ?? '');
        final rawText = (item['text'] ?? '').toString();
        final cleanText = rawText.replaceAll(htmlTags, '').trim();
        if (ayah != null && cleanText.isNotEmpty) {
          result[ayah] = cleanText;
        }
      }
    }

    _tafsirCache[cacheKey] = result;
    return result;
  }

  static final Map<int, List<String>> _verseAudioCache = {};

  /// Récupère les URLs audio MP3 verset par verset (Mishary Alafasy via AlQuran Cloud).
  Future<List<String>> getSurahVerseAudios(int surahId) async {
    if (_verseAudioCache.containsKey(surahId)) {
      return _verseAudioCache[surahId]!;
    }
    final response = await http.get(
      Uri.parse('https://api.alquran.cloud/v1/surah/$surahId/ar.alafasy'),
    );
    if (response.statusCode == 200) {
      final ayahs = json.decode(response.body)['data']['ayahs'] as List;
      final urls = ayahs
          .map((a) => (a['audio'] ?? '').toString())
          .toList();
      _verseAudioCache[surahId] = urls;
      return urls;
    }
    return const [];
  }

  static final Map<String, Map<String, dynamic>> _hifzDataCache = {};

  /// Récupère les métadonnées complètes de la sourate + versets enrichis via Jaloot API v2
  /// pour la langue demandée (`ar`, `en`, `fr`, `es`), avec repli automatique sur AlQuran Cloud.
  Future<Map<String, dynamic>> getSurahHifzData(
    int surahId, {
    String lang = 'fr',
  }) async {
    final cacheKey = '$surahId:$lang';
    if (_hifzDataCache.containsKey(cacheKey)) {
      return _hifzDataCache[cacheKey]!;
    }

    if (hasJalootCredentials) {
      try {
        final arChapterFuture = getJalootChapter(surahId, lang: 'ar');
        final transChapterFuture = lang == 'ar'
            ? Future<Map<String, dynamic>?>.value(null)
            : getJalootChapter(surahId, lang: lang);

        final results = await Future.wait([arChapterFuture, transChapterFuture]);
        final rawAr = results[0];
        final rawTrans = results[1];

        if (rawAr != null && (lang == 'ar' || rawTrans != null)) {
          final arCh = (rawAr['chapter'] is Map
              ? rawAr['chapter']
              : rawAr) as Map<String, dynamic>;
          final transCh = rawTrans != null
              ? ((rawTrans['chapter'] is Map
                  ? rawTrans['chapter']
                  : rawTrans) as Map<String, dynamic>)
              : arCh;

          final arVerses = (arCh['verses'] as List?) ?? const [];
          final transVerses = (transCh['verses'] as List?) ?? const [];
          final prostrations = (arCh['prostrations'] as List?) ?? const [];
          final Map<int, bool> sajdaMap = {};
          for (final p in prostrations) {
            if (p is Map && p['verse_number'] is int) {
              sajdaMap[p['verse_number'] as int] = p['obligatory'] == true;
            }
          }

          if (arVerses.isNotEmpty) {
            final revelation = (arCh['revelation'] as Map?) ?? const {};
            final pages = (arCh['pages'] as Map?) ?? const {};
            final basmala = (arCh['basmala'] as Map?) ?? const {};
            final langObj = (rawTrans?['language'] ?? rawAr['language']) as Map?;

            final List<Map<String, dynamic>> verses = [];
            for (int i = 0; i < arVerses.length; i++) {
              final ar = arVerses[i] as Map<String, dynamic>;
              final tr = i < transVerses.length
                  ? transVerses[i] as Map<String, dynamic>
                  : const <String, dynamic>{};
              final num = ar['number'] as int? ?? (i + 1);
              final trTafsirs = (tr['tafsirs'] as List?) ?? const [];
              final arTafsirs = (ar['tafsirs'] as List?) ?? const [];
              final tafsirs = (trTafsirs.isNotEmpty ? trTafsirs : arTafsirs)
                  .whereType<Map>()
                  .map((t) => Map<String, dynamic>.from(t))
                  .toList();

              final trText = (tr['text'] ??
                      tr['translation'] ??
                      tr['text_$lang'] ??
                      '')
                  .toString()
                  .trim();

              verses.add({
                'verseNumber': num,
                'ar': ar['text'] ?? '',
                'arSimple': ar['text_simple'] ?? '',
                'ph': '',
                'fr': lang == 'ar' ? '' : trText,
                'juz': ar['juz'] ?? 1,
                'page': ar['page'] ?? 1,
                'line': ar['line'],
                'recitation': ar['recitation'],
                'hasSajda': sajdaMap.containsKey(num),
                'sajdaObligatory': sajdaMap[num] ?? false,
                'tafsirs': tafsirs,
              });
            }

            // Si Jaloot n'a pas renvoyé la traduction (ou la phonétique), on complète via AlQuran Cloud
            final needsTranslation = lang != 'ar' &&
                verses.every((v) => (v['fr'] as String).isEmpty);
            if (needsTranslation) {
              try {
                final edition = lang == 'en'
                    ? 'en.asad'
                    : (lang == 'es' ? 'es.cortes' : 'fr.hamidullah');
                final cloudRes = await Future.wait([
                  http.get(Uri.parse(
                      'https://api.alquran.cloud/v1/surah/$surahId/en.transliteration')),
                  http.get(Uri.parse(
                      'https://api.alquran.cloud/v1/surah/$surahId/$edition')),
                ]);
                if (cloudRes[0].statusCode == 200 &&
                    cloudRes[1].statusCode == 200) {
                  final phList =
                      json.decode(cloudRes[0].body)['data']['ayahs'] as List;
                  final trList =
                      json.decode(cloudRes[1].body)['data']['ayahs'] as List;
                  for (int i = 0; i < verses.length; i++) {
                    if (i < phList.length) {
                      verses[i]['ph'] = phList[i]['text'] ?? '';
                    }
                    if (i < trList.length) {
                      verses[i]['fr'] = trList[i]['text'] ?? '';
                    }
                  }
                }
              } catch (_) {}
            }

            final data = {
              'source': 'jaloot',
              'id': arCh['id'] ?? surahId,
              'slug': arCh['slug'] ?? '',
              'versesCount': arCh['verses_count'] ?? verses.length,
              'languageCode': langObj?['code'] ?? lang,
              'languageDirection': langObj?['direction'] ??
                  (lang == 'ar' ? 'rtl' : 'ltr'),
              'nameAr': arCh['name'] ?? '',
              'nameTranslit': arCh['name_transliteration'] ?? '',
              'revelationPlace': revelation['place'] ?? '',
              'revelationType': revelation['type'] ?? '',
              'revelationOrder': revelation['order'],
              'pagesStart': pages['start'] ?? verses.first['page'],
              'pagesEnd': pages['end'] ?? verses.last['page'],
              'basmalaIncluded': basmala['included'] == true,
              'basmalaIsVerse': basmala['is_verse'] == true,
              'prostrationsCount': prostrations.length,
              'verses': verses,
            };
            _hifzDataCache[cacheKey] = data;
            return data;
          }
        }
      } catch (_) {
        // Repli silencieux sur AlQuran Cloud
      }
    }

    final verses = await getSurahHifzVerses(surahId);
    final firstPage = verses.isNotEmpty ? verses.first['page'] : 1;
    final lastPage = verses.isNotEmpty ? verses.last['page'] : 1;
    final data = {
      'source': 'alquran_cloud',
      'languageCode': lang,
      'languageDirection': lang == 'ar' ? 'rtl' : 'ltr',
      'nameAr': '',
      'nameTranslit': '',
      'revelationPlace': '',
      'revelationType': '',
      'revelationOrder': null,
      'pagesStart': firstPage,
      'pagesEnd': lastPage,
      'basmalaIncluded': false,
      'basmalaIsVerse': surahId == 1,
      'verses': verses
          .map((v) => {
                ...v,
                'arSimple': '',
                'line': null,
                'recitation': null,
                'sajdaObligatory': false,
                'tafsirs': const <Map<String, dynamic>>[],
              })
          .toList(),
    };
    _hifzDataCache[cacheKey] = data;
    return data;
  }

  static final Map<int, List<Map<String, dynamic>>> _hifzCache = {};

  /// Récupère une sourate complète via Jaloot API v2 (nécessite JALOOT_API_KEY & JALOOT_API_SECRET).
  Future<Map<String, dynamic>?> getJalootChapter(
    int surahId, {
    String lang = 'ar',
  }) async {
    if (!hasJalootCredentials) return null;
    final uri = Uri.parse('$jalootBaseUrl/chapter/$surahId?lang=$lang');
    final response = await http.get(uri, headers: _jalootHeaders);
    if (response.statusCode == 200) {
      return jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    }
    return null;
  }

  /// Récupère un verset aléatoire (et son tafsir) via Jaloot API v2.
  Future<Map<String, dynamic>?> getJalootRandomVerse({
    String lang = 'fr',
  }) async {
    if (!hasJalootCredentials) return null;
    final uri = Uri.parse('$jalootBaseUrl/verse/random?lang=$lang');
    final response = await http.get(uri, headers: _jalootHeaders);
    if (response.statusCode == 200) {
      return jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    }
    return null;
  }

  /// Récupère les versets enrichis (arabe, phonétique, français, juz, page, sajda) pour l'apprentissage.
  /// Utilise Jaloot API v2 si les identifiants sont configurés, avec repli automatique sur AlQuran Cloud.
  Future<List<Map<String, dynamic>>> getSurahHifzVerses(int surahId) async {
    if (_hifzCache.containsKey(surahId)) {
      return _hifzCache[surahId]!;
    }

    if (hasJalootCredentials) {
      try {
        final results = await Future.wait([
          getJalootChapter(surahId, lang: 'ar'),
          getJalootChapter(surahId, lang: 'fr'),
        ]);
        final arChapter = results[0];
        final frChapter = results[1];
        if (arChapter != null && frChapter != null) {
          final arVerses = (arChapter['verses'] as List?) ?? const [];
          final frVerses = (frChapter['verses'] as List?) ?? const [];
          final prostrations = (arChapter['prostrations'] as List?) ?? const [];
          final sajdaVerses = prostrations
              .map((p) => p is Map ? p['verse_number'] : null)
              .whereType<int>()
              .toSet();

          if (arVerses.isNotEmpty) {
            final List<Map<String, dynamic>> verses = [];
            for (int i = 0; i < arVerses.length; i++) {
              final ar = arVerses[i] as Map<String, dynamic>;
              final fr = i < frVerses.length
                  ? frVerses[i] as Map<String, dynamic>
                  : const <String, dynamic>{};
              final num = ar['number'] as int? ?? (i + 1);
              verses.add({
                'verseNumber': num,
                'ar': ar['text'] ?? '',
                'ph': ar['text_simple'] ?? '',
                'fr': fr['text'] ?? '',
                'juz': ar['juz'] ?? 1,
                'page': ar['page'] ?? 1,
                'hasSajda': sajdaVerses.contains(num),
              });
            }
            _hifzCache[surahId] = verses;
            return verses;
          }
        }
      } catch (_) {
        // Repli silencieux sur AlQuran Cloud si Jaloot échoue
      }
    }

    final responses = await Future.wait([
      http.get(Uri.parse(
          'https://api.alquran.cloud/v1/surah/$surahId/quran-uthmani')),
      http.get(Uri.parse(
          'https://api.alquran.cloud/v1/surah/$surahId/en.transliteration')),
      http.get(Uri.parse(
          'https://api.alquran.cloud/v1/surah/$surahId/fr.hamidullah')),
    ]);

    if (responses[0].statusCode == 200 &&
        responses[1].statusCode == 200 &&
        responses[2].statusCode == 200) {
      final arabicData =
          json.decode(responses[0].body)['data']['ayahs'] as List;
      final phoneticData =
          json.decode(responses[1].body)['data']['ayahs'] as List;
      final frenchData =
          json.decode(responses[2].body)['data']['ayahs'] as List;

      final List<Map<String, dynamic>> verses = [];
      for (int i = 0; i < arabicData.length; i++) {
        final ar = arabicData[i] as Map<String, dynamic>;
        final sajdaRaw = ar['sajda'];
        final hasSajda = sajdaRaw == true || sajdaRaw is Map;
        verses.add({
          'verseNumber': ar['numberInSurah'] ?? (i + 1),
          'ar': ar['text'] ?? '',
          'ph': phoneticData[i]['text'] ?? '',
          'fr': frenchData[i]['text'] ?? '',
          'juz': ar['juz'] ?? 1,
          'page': ar['page'] ?? 1,
          'hasSajda': hasSajda,
        });
      }
      _hifzCache[surahId] = verses;
      return verses;
    } else {
      throw Exception('Impossible de charger les versets de la sourate');
    }
  }
}
