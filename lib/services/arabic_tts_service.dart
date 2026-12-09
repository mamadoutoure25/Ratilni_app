import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:path_provider/path_provider.dart';

class ArabicTtsService {
  ArabicTtsService._internal();
  static final ArabicTtsService instance = ArabicTtsService._internal();

  final AudioPlayer _player = AudioPlayer();
  final FlutterTts _tts = FlutterTts();
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 6),
      receiveTimeout: const Duration(seconds: 8),
      headers: {'User-Agent': 'Mozilla/5.0'},
    ),
  );

  bool _initialized = false;
  bool _arabicAvailable = true;
  double _speechRate = 0.40;
  Directory? _cacheDir;

  double get speechRate => _speechRate;
  bool get isArabicAvailable => _arabicAvailable;

  String _textToKey(String text) {
    final hex = text.runes
        .map((r) => r.toRadixString(16).padLeft(4, '0'))
        .join('_');
    return 'u_$hex';
  }

  Future<void> init() async {
    if (_initialized) return;
    try {
      if (!kIsWeb) {
        final appDir = await getApplicationDocumentsDirectory();
        _cacheDir = Directory('${appDir.path}/tts_cache');
        if (!_cacheDir!.existsSync()) {
          _cacheDir!.createSync(recursive: true);
        }
      }

      await _tts.awaitSpeakCompletion(true);
      await _selectBestArabicVoice();
      await _tts.setSpeechRate(_speechRate);
      await _tts.setPitch(1.0);
      await _tts.setVolume(1.0);
      _initialized = true;
    } catch (e) {
      debugPrint('ArabicTtsService init error: $e');
    }
  }

  Future<void> _selectBestArabicVoice() async {
    try {
      final isSaAvailable = await _tts.isLanguageAvailable('ar-SA');
      if (isSaAvailable == true) {
        await _tts.setLanguage('ar-SA');
        _arabicAvailable = true;
      } else {
        final isArAvailable = await _tts.isLanguageAvailable('ar');
        if (isArAvailable == true) {
          await _tts.setLanguage('ar');
          _arabicAvailable = true;
        } else {
          await _tts.setLanguage('ar-SA');
          _arabicAvailable = false;
        }
      }

      final voices = await _tts.getVoices;
      if (voices is List) {
        final arabicVoices = voices
            .whereType<Map>()
            .where((v) =>
                (v['locale']?.toString().toLowerCase().startsWith('ar') ??
                    false))
            .toList();
        if (arabicVoices.isNotEmpty) {
          // Prefer ar-SA or ar-XA network/wavenet voices if available
          arabicVoices.sort((a, b) {
            final aScore = _voiceScore(a);
            final bScore = _voiceScore(b);
            return bScore.compareTo(aScore);
          });
          final best = arabicVoices.first;
          await _tts.setVoice({
            'name': best['name'].toString(),
            'locale': best['locale'].toString(),
          });
        }
      }
    } catch (e) {
      debugPrint('ArabicTtsService voice selection error: $e');
    }
  }

  int _voiceScore(Map voice) {
    final name = voice['name']?.toString().toLowerCase() ?? '';
    final locale = voice['locale']?.toString().toLowerCase() ?? '';
    int score = 0;
    if (locale == 'ar-sa') score += 10;
    if (locale.startsWith('ar-x')) score += 6;
    if (name.contains('network') || name.contains('wavenet')) score += 5;
    if (name.contains('local')) score += 2;
    return score;
  }

  Future<void> setSpeechRate(double rate) async {
    _speechRate = rate.clamp(0.2, 0.8);
    try {
      await _tts.setSpeechRate(_speechRate);
      await _player.setSpeed(_speechRate <= 0.45 ? 0.85 : 1.0);
    } catch (e) {
      debugPrint('ArabicTtsService setSpeechRate error: $e');
    }
  }

  Future<void> speak(String text) async {
    final clean = text.trim();
    if (clean.isEmpty) return;
    await init();

    final key = _textToKey(clean);
    final assetPath = 'assets/audio/arabic/$key.mp3';
    final mediaTag = MediaItem(
      id: key,
      title: clean,
      album: 'Alphabet Arabe',
    );

    // 1. Try pre-bundled high-quality MP3 asset (100% offline, instant)
    try {
      await rootBundle.load(assetPath);
      await _stopAll();
      await _player.setAudioSource(
        AudioSource.asset(assetPath, tag: mediaTag),
      );
      await _player.setSpeed(_speechRate <= 0.45 ? 0.85 : 1.0);
      await _player.play();
      return;
    } catch (e) {
      debugPrint('ArabicTtsService asset play failed ($assetPath): $e');
    }

    // 2. Try local MP3 cache or download & cache for custom assembled words
    if (!kIsWeb && _cacheDir != null) {
      final cachedFile = File('${_cacheDir!.path}/$key.mp3');
      if (cachedFile.existsSync() && cachedFile.lengthSync() > 500) {
        try {
          await _stopAll();
          await _player.setAudioSource(
            AudioSource.file(cachedFile.path, tag: mediaTag),
          );
          await _player.setSpeed(_speechRate <= 0.45 ? 0.85 : 1.0);
          await _player.play();
          return;
        } catch (e) {
          debugPrint('ArabicTtsService cached play failed: $e');
        }
      }

      try {
        final url =
            'https://translate.google.com/translate_tts?ie=UTF-8&client=tw-ob&tl=ar&q=${Uri.encodeComponent(clean)}';
        final response = await _dio.get<List<int>>(
          url,
          options: Options(responseType: ResponseType.bytes),
        );
        final bytes = response.data;
        if (bytes != null && bytes.length > 500) {
          await cachedFile.writeAsBytes(bytes);
          await _stopAll();
          await _player.setAudioSource(
            AudioSource.file(cachedFile.path, tag: mediaTag),
          );
          await _player.setSpeed(_speechRate <= 0.45 ? 0.85 : 1.0);
          await _player.play();
          return;
        }
      } catch (e) {
        debugPrint('ArabicTtsService remote MP3 fetch failed: $e');
      }
    }

    // 3. Fallback to native flutter_tts
    try {
      await _stopAll();
      await _tts.speak(clean);
    } catch (e) {
      debugPrint('ArabicTtsService fallback speak error: $e');
    }
  }

  Future<void> _stopAll() async {
    try {
      await _player.stop();
    } catch (_) {}
    try {
      await _tts.stop();
    } catch (_) {}
  }

  Future<void> stop() async {
    await _stopAll();
  }
}
