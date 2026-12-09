import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/arabic_letter_model.dart';

class AlphabetService {
  static List<ArabicLetter>? _cachedLetters;

  static Future<List<ArabicLetter>> loadAlphabet() async {
    if (_cachedLetters != null) return _cachedLetters!;
    final raw = await rootBundle.loadString('assets/data/alphabet.json');
    final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
    _cachedLetters = decoded
        .map((e) => ArabicLetter.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
    return _cachedLetters!;
  }
}
