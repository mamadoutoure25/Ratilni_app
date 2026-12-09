class LetterForms {
  final String isolated;
  final String initial;
  final String medial;
  final String finalForm;

  const LetterForms({
    required this.isolated,
    required this.initial,
    required this.medial,
    required this.finalForm,
  });

  factory LetterForms.fromJson(Map<String, dynamic> json) {
    return LetterForms(
      isolated: json['isolated'] as String? ?? '',
      initial: json['initial'] as String? ?? '',
      medial: json['medial'] as String? ?? '',
      finalForm: json['final'] as String? ?? '',
    );
  }
}

class LetterVowels {
  final String fatha;
  final String kasra;
  final String damma;
  final String sukun;

  const LetterVowels({
    required this.fatha,
    required this.kasra,
    required this.damma,
    required this.sukun,
  });

  factory LetterVowels.fromJson(Map<String, dynamic> json) {
    return LetterVowels(
      fatha: json['fatha'] as String? ?? '',
      kasra: json['kasra'] as String? ?? '',
      damma: json['damma'] as String? ?? '',
      sukun: json['sukun'] as String? ?? '',
    );
  }
}

class LetterMadd {
  final String alif;
  final String ya;
  final String waw;

  const LetterMadd({
    required this.alif,
    required this.ya,
    required this.waw,
  });

  factory LetterMadd.fromJson(Map<String, dynamic> json) {
    return LetterMadd(
      alif: json['alif'] as String? ?? '',
      ya: json['ya'] as String? ?? '',
      waw: json['waw'] as String? ?? '',
    );
  }
}

class LetterTanween {
  final String fathatan;
  final String kasratan;
  final String dammatan;

  const LetterTanween({
    required this.fathatan,
    required this.kasratan,
    required this.dammatan,
  });

  factory LetterTanween.fromJson(Map<String, dynamic> json) {
    return LetterTanween(
      fathatan: json['fathatan'] as String? ?? '',
      kasratan: json['kasratan'] as String? ?? '',
      dammatan: json['dammatan'] as String? ?? '',
    );
  }
}

class LetterShadda {
  final String fatha;
  final String kasra;
  final String damma;

  const LetterShadda({
    required this.fatha,
    required this.kasra,
    required this.damma,
  });

  factory LetterShadda.fromJson(Map<String, dynamic> json) {
    return LetterShadda(
      fatha: json['fatha'] as String? ?? '',
      kasra: json['kasra'] as String? ?? '',
      damma: json['damma'] as String? ?? '',
    );
  }
}

class ArabicLetter {
  final int id;
  final String name;
  final String arabicName;
  final String phonetic;
  final bool nonConnector;
  final LetterForms forms;
  final LetterVowels vowels;
  final LetterMadd madd;
  final LetterTanween tanween;
  final LetterShadda shadda;

  const ArabicLetter({
    required this.id,
    required this.name,
    required this.arabicName,
    required this.phonetic,
    required this.nonConnector,
    required this.forms,
    required this.vowels,
    required this.madd,
    required this.tanween,
    required this.shadda,
  });

  factory ArabicLetter.fromJson(Map<String, dynamic> json) {
    return ArabicLetter(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      arabicName: json['arabic_name'] as String? ?? '',
      phonetic: json['phonetic'] as String? ?? '',
      nonConnector: json['non_connector'] as bool? ?? false,
      forms: LetterForms.fromJson(
        Map<String, dynamic>.from(json['forms'] as Map? ?? {}),
      ),
      vowels: LetterVowels.fromJson(
        Map<String, dynamic>.from(json['vowels'] as Map? ?? {}),
      ),
      madd: LetterMadd.fromJson(
        Map<String, dynamic>.from(json['madd'] as Map? ?? {}),
      ),
      tanween: LetterTanween.fromJson(
        Map<String, dynamic>.from(json['tanween'] as Map? ?? {}),
      ),
      shadda: LetterShadda.fromJson(
        Map<String, dynamic>.from(json['shadda'] as Map? ?? {}),
      ),
    );
  }
}

class ReadingWord {
  final List<String> syllables;
  final String word;
  final String transliteration;
  final String translation;
  final int level;

  const ReadingWord({
    required this.syllables,
    required this.word,
    required this.transliteration,
    required this.translation,
    this.level = 1,
  });
}

const List<ReadingWord> kReadingWords = [
  // Niveau 1 : Voyelles courtes (Fatḥa, Kasra, Ḍamma)
  ReadingWord(
    syllables: ['كَ', 'تَ', 'بَ'],
    word: 'كَتَبَ',
    transliteration: 'kataba',
    translation: 'Il a écrit',
    level: 1,
  ),
  ReadingWord(
    syllables: ['قَ', 'رَ', 'أَ'],
    word: 'قَرَأَ',
    transliteration: "qara'a",
    translation: 'Il a lu',
    level: 1,
  ),
  ReadingWord(
    syllables: ['دَ', 'رَ', 'سَ'],
    word: 'دَرَسَ',
    transliteration: 'darasa',
    translation: 'Il a étudié',
    level: 1,
  ),
  ReadingWord(
    syllables: ['ذَ', 'هَ', 'بَ'],
    word: 'ذَهَبَ',
    transliteration: 'dhahaba',
    translation: 'Il est parti',
    level: 1,
  ),
  ReadingWord(
    syllables: ['عَ', 'لِ', 'مَ'],
    word: 'عَلِمَ',
    transliteration: "'alima",
    translation: 'Il a su',
    level: 1,
  ),
  ReadingWord(
    syllables: ['سَ', 'مِ', 'عَ'],
    word: 'سَمِعَ',
    transliteration: "sami'a",
    translation: 'Il a entendu',
    level: 1,
  ),
  ReadingWord(
    syllables: ['جَ', 'لَ', 'سَ'],
    word: 'جَلَسَ',
    transliteration: 'jalasa',
    translation: "Il s'est assis",
    level: 1,
  ),
  ReadingWord(
    syllables: ['فَ', 'تَ', 'حَ'],
    word: 'فَتَحَ',
    transliteration: 'fataḥa',
    translation: 'Il a ouvert',
    level: 1,
  ),
  ReadingWord(
    syllables: ['شَ', 'رِ', 'بَ'],
    word: 'شَرِبَ',
    transliteration: 'shariba',
    translation: 'Il a bu',
    level: 1,
  ),
  ReadingWord(
    syllables: ['كَ', 'بُ', 'رَ'],
    word: 'كَبُرَ',
    transliteration: 'kabura',
    translation: 'Il a grandi',
    level: 1,
  ),
  ReadingWord(
    syllables: ['حَ', 'سُ', 'نَ'],
    word: 'حَسُنَ',
    transliteration: 'ḥasuna',
    translation: 'Il est devenu bon',
    level: 1,
  ),
  ReadingWord(
    syllables: ['نَ', 'ظَ', 'رَ'],
    word: 'نَظَرَ',
    transliteration: 'naẓara',
    translation: 'Il a regardé',
    level: 1,
  ),

  // Niveau 2 : Sukūn, Madd (ا / و / ي), Tanween et Shadda
  ReadingWord(
    syllables: ['بَ', 'يْ', 'تٌ'],
    word: 'بَيْتٌ',
    transliteration: 'baytun',
    translation: 'Une maison (Sukun + Tanween)',
    level: 2,
  ),
  ReadingWord(
    syllables: ['كِ', 'تَا', 'بٌ'],
    word: 'كِتَابٌ',
    transliteration: 'kitābun',
    translation: 'Un livre (Madd + Tanween)',
    level: 2,
  ),
  ReadingWord(
    syllables: ['شَ', 'مْ', 'سٌ'],
    word: 'شَمْسٌ',
    transliteration: 'shamsun',
    translation: 'Un soleil (Sukun + Tanween)',
    level: 2,
  ),
  ReadingWord(
    syllables: ['قَ', 'مَ', 'رٌ'],
    word: 'قَمَرٌ',
    transliteration: 'qamarun',
    translation: 'Une lune (Tanween)',
    level: 2,
  ),
  ReadingWord(
    syllables: ['رَ', 'بُّ', 'نَا'],
    word: 'رَبُّنَا',
    transliteration: 'rabbunā',
    translation: 'Notre Seigneur (Shadda + Madd)',
    level: 2,
  ),
  ReadingWord(
    syllables: ['مُ', 'حَ', 'مَّ', 'دٌ'],
    word: 'مُحَمَّدٌ',
    transliteration: 'muḥammadun',
    translation: 'Muhammad (Shadda + Tanween)',
    level: 2,
  ),
  ReadingWord(
    syllables: ['رَ', 'سُو', 'لٌ'],
    word: 'رَسُولٌ',
    transliteration: 'rasūlun',
    translation: 'Un messager (Madd Wāw + Tanween)',
    level: 2,
  ),
  ReadingWord(
    syllables: ['كَ', 'رِي', 'مٌ'],
    word: 'كَرِيمٌ',
    transliteration: 'karīmun',
    translation: 'Généreux (Madd Yā + Tanween)',
    level: 2,
  ),
  ReadingWord(
    syllables: ['نُو', 'رٌ'],
    word: 'نُورٌ',
    transliteration: 'nūrun',
    translation: 'Une lumière (Madd Wāw + Tanween)',
    level: 2,
  ),
  ReadingWord(
    syllables: ['جَ', 'نَّ', 'ةٌ'],
    word: 'جَنَّةٌ',
    transliteration: 'jannatun',
    translation: 'Un jardin / Paradis (Shadda + Tā Marbūṭa)',
    level: 2,
  ),
  ReadingWord(
    syllables: ['قَ', 'لْ', 'بٌ'],
    word: 'قَلْبٌ',
    transliteration: 'qalbun',
    translation: 'Un cœur (Sukun + Tanween)',
    level: 2,
  ),
  ReadingWord(
    syllables: ['صَ', 'بْ', 'رًا'],
    word: 'صَبْرًا',
    transliteration: 'ṣabran',
    translation: 'Patience (Sukun + Tanween Fatḥ)',
    level: 2,
  ),

  // Niveau 3 : Mots longs, Al-Qamariyya et Al-Shamsiyya
  ReadingWord(
    syllables: ['مَ', 'سْ', 'جِ', 'دٌ'],
    word: 'مَسْجِدٌ',
    transliteration: 'masjidun',
    translation: 'Une mosquée (4 lettres + Sukun)',
    level: 3,
  ),
  ReadingWord(
    syllables: ['مَ', 'دْ', 'رَ', 'سَ', 'ةٌ'],
    word: 'مَدْرَسَةٌ',
    transliteration: 'madrasatun',
    translation: 'Une école (Sukun + Tā Marbūṭa)',
    level: 3,
  ),
  ReadingWord(
    syllables: ['الْ', 'حَ', 'مْ', 'دُ'],
    word: 'الْحَمْدُ',
    transliteration: 'al-ḥamdu',
    translation: 'La louange (Al-Qamariyya + Sukun)',
    level: 3,
  ),
  ReadingWord(
    syllables: ['الْ', 'كِ', 'تَا', 'بُ'],
    word: 'الْكِتَابُ',
    transliteration: 'al-kitābu',
    translation: 'Le livre (Al-Qamariyya + Madd)',
    level: 3,
  ),
  ReadingWord(
    syllables: ['ال', 'شَّ', 'مْ', 'سُ'],
    word: 'الشَّمْسُ',
    transliteration: 'ash-shamsu',
    translation: 'Le soleil (Al-Shamsiyya + Shadda)',
    level: 3,
  ),
  ReadingWord(
    syllables: ['مُ', 'سْ', 'لِ', 'مُو', 'نَ'],
    word: 'مُسْلِمُونَ',
    transliteration: 'muslimūna',
    translation: 'Des musulmans (Sukun + Madd Wāw)',
    level: 3,
  ),
  // Niveau 4 : Expressions courantes (Dhikr, formules et liaison avec اللَّهِ)
  ReadingWord(
    syllables: ['بِ', 'سْ', 'مِ', 'ال', 'لَّ', 'هِ'],
    word: 'بِسْمِ اللَّهِ',
    transliteration: 'bismillāhi',
    translation: "Au nom d'Allah",
    level: 4,
  ),
  ReadingWord(
    syllables: ['الْ', 'حَ', 'مْ', 'دُ', 'لِ', 'لَّ', 'هِ'],
    word: 'الْحَمْدُ لِلَّهِ',
    transliteration: 'al-ḥamdu lillāhi',
    translation: 'La louange est à Allah',
    level: 4,
  ),
  ReadingWord(
    syllables: ['سُ', 'بْ', 'حَا', 'نَ', 'ال', 'لَّ', 'هِ'],
    word: 'سُبْحَانَ اللَّهِ',
    transliteration: 'subḥāna llāhi',
    translation: 'Gloire à Allah',
    level: 4,
  ),
  ReadingWord(
    syllables: ['ال', 'لَّ', 'هُ', 'أَ', 'كْ', 'بَ', 'رُ'],
    word: 'اللَّهُ أَكْبَرُ',
    transliteration: 'allāhu akbaru',
    translation: 'Allah est le Plus Grand',
    level: 4,
  ),
  ReadingWord(
    syllables: ['مَا', 'شَا', 'ءَ', 'ال', 'لَّ', 'هِ'],
    word: 'مَا شَاءَ اللَّهِ',
    transliteration: "mā shā'a llāhu",
    translation: "Ce qu'Allah a voulu",
    level: 4,
  ),
  ReadingWord(
    syllables: ['إِ', 'نْ', 'شَا', 'ءَ', 'ال', 'لَّ', 'هِ'],
    word: 'إِنْ شَاءَ اللَّهِ',
    transliteration: "in shā'a llāhu",
    translation: 'Si Allah le veut',
    level: 4,
  ),
  ReadingWord(
    syllables: ['بَا', 'رَ', 'كَ', 'ال', 'لَّ', 'هُ'],
    word: 'بَارَكَ اللَّهُ',
    transliteration: 'bāraka llāhu',
    translation: "Qu'Allah bénisse",
    level: 4,
  ),
  ReadingWord(
    syllables: ['يَا', 'رَ', 'بِّ'],
    word: 'يَا رَبِّ',
    transliteration: 'yā rabbi',
    translation: 'Ô mon Seigneur',
    level: 4,
  ),
  // Niveau 5 : Phrases complètes et formules longues
  ReadingWord(
    syllables: ['بِ', 'سْ', 'مِ', 'ال', 'لَّ', 'هِ', 'ال', 'رَّ', 'حْ', 'مَ', 'نِ', 'ال', 'رَّ', 'حِي', 'مِ'],
    word: 'بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ',
    transliteration: 'bismillāhi r-raḥmāni r-raḥīmi',
    translation: "Au nom d'Allah, le Tout Miséricordieux, le Très Miséricordieux",
    level: 5,
  ),
  ReadingWord(
    syllables: ['الْ', 'حَ', 'مْ', 'دُ', 'لِ', 'لَّ', 'هِ', 'رَ', 'بِّ', 'الْ', 'عَا', 'لَ', 'مِي', 'نَ'],
    word: 'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ',
    transliteration: 'al-ḥamdu lillāhi rabbi l-ʿālamīna',
    translation: "La louange est à Allah, Seigneur de l'univers",
    level: 5,
  ),
  ReadingWord(
    syllables: ['لَا', 'إِ', 'لَ', 'هَ', 'إِ', 'لَّا', 'ال', 'لَّ', 'هُ'],
    word: 'لَا إِلَهَ إِلَّا اللَّهُ',
    transliteration: 'lā ilāha illā llāhu',
    translation: "Il n'y a de divinité qu'Allah",
    level: 5,
  ),
  ReadingWord(
    syllables: ['سُ', 'بْ', 'حَا', 'نَ', 'ال', 'لَّ', 'هِ', 'وَ', 'بِ', 'حَ', 'مْ', 'دِ', 'هِ'],
    word: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ',
    transliteration: 'subḥāna llāhi wa biḥamdihi',
    translation: 'Gloire et louange à Allah',
    level: 5,
  ),
  ReadingWord(
    syllables: ['أَ', 'سْ', 'تَ', 'غْ', 'فِ', 'رُ', 'ال', 'لَّ', 'هَ', 'الْ', 'عَ', 'ظِي', 'مَ'],
    word: 'أَسْتَغْفِرُ اللَّهَ الْعَظِيمَ',
    transliteration: 'astaghfiru llāha l-ʿaẓīma',
    translation: "Je demande pardon à Allah l'Immense",
    level: 5,
  ),
  ReadingWord(
    syllables: ['لَا', 'حَ', 'وْ', 'لَ', 'وَ', 'لَا', 'قُ', 'وَّ', 'ةَ', 'إِ', 'لَّا', 'بِ', 'ال', 'لَّ', 'هِ'],
    word: 'لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ',
    transliteration: 'lā ḥawla wa lā quwwata illā billāhi',
    translation: "Il n'y a de force ni de puissance qu'en Allah",
    level: 5,
  ),
  ReadingWord(
    syllables: ['ال', 'سَّ', 'لَا', 'مُ', 'عَ', 'لَ', 'يْ', 'كُ', 'مْ', 'وَ', 'رَ', 'حْ', 'مَ', 'تُ', 'ال', 'لَّ', 'هِ'],
    word: 'السَّلَامُ عَلَيْكُمْ وَرَحْمَةُ اللَّهِ',
    transliteration: 'as-salāmu ʿalaykum wa raḥmatu llāhi',
    translation: "Que la paix et la miséricorde d'Allah soient sur vous",
    level: 5,
  ),
  ReadingWord(
    syllables: ['صَ', 'لَّى', 'ال', 'لَّ', 'هُ', 'عَ', 'لَ', 'يْ', 'هِ', 'وَ', 'سَ', 'لَّ', 'مَ'],
    word: 'صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ',
    transliteration: 'ṣallā llāhu ʿalayhi wa sallama',
    translation: "Que la prière d'Allah et Son salut soient sur lui",
    level: 5,
  ),
];
