import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:qira/models/arabic_letter_model.dart';

void main() {
  test('alphabet.json contains all 28 Arabic letters with complete forms and vowels', () {
    final file = File('assets/data/alphabet.json');
    expect(file.existsSync(), isTrue);

    final List<dynamic> decoded = jsonDecode(file.readAsStringSync()) as List<dynamic>;
    final letters = decoded
        .map((e) => ArabicLetter.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();

    expect(letters.length, 28);

    final nonConnectors = letters.where((l) => l.nonConnector).toList();
    expect(nonConnectors.length, 6);
    expect(
      nonConnectors.map((l) => l.forms.isolated).toList(),
      ['ا', 'د', 'ذ', 'ر', 'ز', 'و'],
    );

    for (final letter in letters) {
      expect(letter.name, isNotEmpty);
      expect(letter.arabicName, isNotEmpty);
      expect(letter.forms.isolated, isNotEmpty);
      expect(letter.forms.initial, isNotEmpty);
      expect(letter.forms.medial, isNotEmpty);
      expect(letter.forms.finalForm, isNotEmpty);
      expect(letter.vowels.fatha, isNotEmpty);
      expect(letter.vowels.kasra, isNotEmpty);
      expect(letter.vowels.damma, isNotEmpty);
      expect(letter.vowels.sukun, isNotEmpty);
      expect(letter.madd.alif, isNotEmpty);
      expect(letter.madd.ya, isNotEmpty);
      expect(letter.madd.waw, isNotEmpty);
      expect(letter.tanween.fathatan, isNotEmpty);
      expect(letter.tanween.kasratan, isNotEmpty);
      expect(letter.tanween.dammatan, isNotEmpty);
      expect(letter.shadda.fatha, isNotEmpty);
      expect(letter.shadda.kasra, isNotEmpty);
      expect(letter.shadda.damma, isNotEmpty);
    }
  });
}
