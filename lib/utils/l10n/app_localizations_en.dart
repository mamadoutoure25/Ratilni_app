// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get letters => '28 letters, vowels, and joining';

  @override
  String get slow => 'Slow';

  @override
  String get normal => 'Normal';

  @override
  String get alphabet => 'alphabet';

  @override
  String get vowels => 'vowels';

  @override
  String get assembly => 'assembly';

  @override
  String get allLetters => 'All (28)';

  @override
  String get nonConnectors => 'Non-joining (6)';

  @override
  String get nonConnectingLettersRule =>
      'These 6 letters (ا, د, ذ, ر, ز, و) never connect to the following letter.';

  @override
  String get tapLetterHint =>
      'Tap a letter to see its 4 forms, its vowels, and listen to it.';

  @override
  String get chooseLetterVowelsPrompt =>
      'Choose a letter to test all its vowels:';

  @override
  String get learnToRead => 'Learn to read';

  @override
  String get shortVowelsTitle => 'Short vowels (Harakat / التشكيل)';

  @override
  String get shortVowelsSubtitle => 'Combining marks placed above or below.';

  @override
  String get fathaLabel => 'Fatha (ـَ)';

  @override
  String get fathaSound => 'Short [a] sound';

  @override
  String get kasraLabel => 'Kasra (ـِ)';

  @override
  String get kasraSound => 'Short [i] sound';

  @override
  String get dammaLabel => 'Damma (ـُ)';

  @override
  String get dammaSound => 'Short [u] sound';

  @override
  String get sukunLabel => 'Sukun (ـْ)';

  @override
  String get sukunSound => 'Unvoweled consonant';

  @override
  String get longVowelsTitle => 'Long vowels (Madd — Level 2)';

  @override
  String get longVowelsSubtitle => 'Lengthening the sound with ا, ي, or و.';

  @override
  String get maddAlifLabel => 'Madd Alif';

  @override
  String get maddAlifSound => 'Long [ā] sound';

  @override
  String get maddYaLabel => 'Madd Ya';

  @override
  String get maddYaSound => 'Long [ī] sound';

  @override
  String get maddWawLabel => 'Madd Waw';

  @override
  String get maddWawSound => 'Long [ū] sound';

  @override
  String get tanweenTitle => 'Tanween (Double ending vowel)';

  @override
  String get tanweenSubtitle => 'Adds a nasal [n] sound at the end of a word.';

  @override
  String get fathatanLabel => 'Fathatan (ـً)';

  @override
  String get fathatanSound => '[an] sound';

  @override
  String get kasratanLabel => 'Kasratan (ـٍ)';

  @override
  String get kasratanSound => '[in] sound';

  @override
  String get dammatanLabel => 'Dammatan (ـٌ)';

  @override
  String get dammatanSound => '[un] sound';

  @override
  String get shaddaTitle => 'Shadda (ـّ — Doubled consonant)';

  @override
  String get shaddaSubtitle => 'Doubles the emphasis on the consonant.';

  @override
  String get shaddaFathaLabel => 'Shadda + Fatha';

  @override
  String get shaddaFathaSound => 'Double + [a]';

  @override
  String get shaddaKasraLabel => 'Shadda + Kasra';

  @override
  String get shaddaKasraSound => 'Double + [i]';

  @override
  String get shaddaDammaLabel => 'Shadda + Damma';

  @override
  String get shaddaDammaSound => 'Double + [u]';

  @override
  String get progressiveWordsTitle =>
      'Progressive words (Syllables → Joined word)';

  @override
  String get allFilter => 'All';

  @override
  String levelLabel(int level) {
    return 'Level $level';
  }

  @override
  String get listenWord => 'Listen to the word';

  @override
  String get step1TapSyllables => 'Step 1 — Tap each syllable:';

  @override
  String get step2AssembleWord => 'Step 2 — Assemble the word';

  @override
  String get freeAssemblerTitle => 'Free assembly workshop';

  @override
  String get freeAssemblerSubtitle =>
      'Choose a vowel then add letters to see the word form.';

  @override
  String get speakTooltip => 'Speak';

  @override
  String get clearTooltip => 'Clear';

  @override
  String get tapLettersBelowHint => 'Tap letters below';

  @override
  String get navHome => 'Home';

  @override
  String get navSurahs => 'Surahs';

  @override
  String get navFavorites => 'Favorites';

  @override
  String get navHadiths => 'Hadiths';

  @override
  String get navMore => 'More';

  @override
  String get welcomeTagline => 'QURAN · RECITATIONS · HADITHS';

  @override
  String get welcomeSubtitle => 'Listen. Reflect. Live better.';

  @override
  String get welcomeReminderLabel => 'DAILY REMINDER';

  @override
  String get welcomeQuote =>
      '\"And We have certainly made the Quran easy for remembrance.\"';

  @override
  String get welcomeQuoteSource => 'Surah Al-Qamar · 54:17';

  @override
  String get welcomeStartListening => 'Start listening';

  @override
  String get homeResumeTitle => 'Continue listening';

  @override
  String get homeNextTitle => 'Listen next';

  @override
  String get homeGreeting => 'As-salamu alaykum';

  @override
  String get changeLanguageTooltip => 'Change language';

  @override
  String get homeSearchHint => 'Search a surah or number...';

  @override
  String get statusNowPlaying => 'NOW PLAYING';

  @override
  String get statusDiscover => 'DISCOVER';

  @override
  String surahNumberLabel(String number) {
    return 'Surah $number';
  }

  @override
  String get openPlayer => 'Open player';

  @override
  String get listen => 'Listen';

  @override
  String get memorizeTitle => 'Memorize';

  @override
  String get memorizeSubtitleShort => 'Hifz, hiding & quiz';

  @override
  String get tafsirTitleShort => 'Tafsir';

  @override
  String get tafsirSubtitleShort => 'FR, Arabic & English';

  @override
  String get recitersTitle => 'Reciters';

  @override
  String voicesAvailableCount(int count) {
    return '$count voices available';
  }

  @override
  String get offlineTitle => 'Offline';

  @override
  String get savedSurahsSubtitle => 'Saved surahs';

  @override
  String get learnArabicAlphabetTitle => 'Learn the Arabic alphabet';

  @override
  String get learnArabicAlphabetSubtitle =>
      '28 letters, 4 positions, vowels & joining';

  @override
  String get verseOfDayLabel => 'VERSE OF THE DAY';

  @override
  String get verseOfDayQuote =>
      '\"Verily, in the remembrance of Allah do hearts find rest.\"';

  @override
  String get verseOfDaySource => 'Surah Ar-Ra\'d · 13:28';

  @override
  String get seeAll => 'See all';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get moreAppSubtitle => 'Audio Quran & Hadiths';

  @override
  String get moreSectionLibrary => 'Library & Preferences';

  @override
  String get moreMemorizationTitle => 'Memorization & Hifz';

  @override
  String get moreMemorizationSubtitle => 'Spaced repetition, hiding & quiz';

  @override
  String get moreTafsirTitle => 'Surah & verse Tafsir';

  @override
  String get moreTafsirSubtitle => 'French (Al-Mukhtasar), Arabic & English';

  @override
  String get moreLearnArabicTitle => 'Learn to read Arabic';

  @override
  String get chooseVoice => 'Choose a voice';

  @override
  String get moreOfflineDownloadsTitle => 'Offline downloads';

  @override
  String get moreOfflineDownloadsSubtitle => 'Manage saved surahs';

  @override
  String get appearanceTitle => 'Appearance';

  @override
  String get languageTitle => 'Language';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsSubtitle => 'Manage alerts';

  @override
  String get aboutSectionTitle => 'About';

  @override
  String get aboutRatilni => 'About Ratilni';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get rateApp => 'Rate the app';

  @override
  String get chooseLanguageTitle => 'Choose language';

  @override
  String get makkiTab => 'Meccan';

  @override
  String get madaniTab => 'Medinan';

  @override
  String get searchSurahHint => 'Surah name or number';

  @override
  String get noSurahFound => 'No surah found';

  @override
  String get tryAnotherSearch => 'Try another name or number.';

  @override
  String get myFavoritesTitle => 'My favorites';

  @override
  String surahsCountTab(int count) {
    return 'Surahs ($count)';
  }

  @override
  String recitersCountTab(int count) {
    return 'Reciters ($count)';
  }

  @override
  String get noFavoriteSurahTitle => 'No favorite surah';

  @override
  String get noFavoriteSurahSubtitle =>
      'Tap the heart in the player to find your favorite surahs here.';

  @override
  String savedSurahsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saved surahs',
      one: '1 saved surah',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteReciterTitle => 'No favorite reciter';

  @override
  String get noFavoriteReciterSubtitle =>
      'Tap a reciter\'s heart to quickly find them here.';

  @override
  String reciterSelectedSnack(String name) {
    return '$name selected';
  }

  @override
  String get makkiLabel => 'Meccan';

  @override
  String get madaniLabel => 'Medinan';

  @override
  String pageShort(int page) {
    return 'p.$page';
  }

  @override
  String get deleteDownloadTitle => 'Delete download?';

  @override
  String deleteDownloadMessage(String surah, String reciter) {
    return '$surah ($reciter) will no longer be available offline.';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String downloadDeletedSnack(String surah) {
    return '$surah deleted.';
  }

  @override
  String get noDownloadsTitle => 'No downloaded surah';

  @override
  String get noDownloadsSubtitle =>
      'Download surahs from the player to listen offline.';

  @override
  String get searchReciterHint => 'Search a reciter';

  @override
  String get surahFilterLabel => 'Surah';

  @override
  String get rewayaFilterLabel => 'Recitation';

  @override
  String get noReciterFound => 'No reciter found';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get chooseSurahTitle => 'Choose a surah';

  @override
  String get chooseRewayaTitle => 'Choose a recitation (rewaya)';

  @override
  String get noFilterItemsAvailable => 'No items available for this filter.';

  @override
  String get alreadyDownloadedSnack => 'Already downloaded!';

  @override
  String get downloadCompleteSnack => 'Download complete!';

  @override
  String get downloadErrorSnack => 'Download error';

  @override
  String get nowPlayingLabel => 'Now playing';

  @override
  String get selectSurahPlaceholder => 'Select a surah';

  @override
  String get textModeLabel => 'Text';

  @override
  String get coverModeLabel => 'Cover';

  @override
  String get noSurahPlaceholder => 'No surah';

  @override
  String get selectReciterPlaceholder => 'Select a reciter';

  @override
  String speedLabel(String speed) {
    return 'Speed ${speed}x';
  }

  @override
  String get timerLabel => 'Timer';

  @override
  String get timerFeatureName => 'Timer';

  @override
  String get translationLabel => 'Translation';

  @override
  String comingSoonMessage(String feature) {
    return '$feature will be available soon.';
  }

  @override
  String get downloadLabel => 'Download';

  @override
  String get downloadedLabel => 'Downloaded';

  @override
  String get textAndTranslationTitle => 'Text and translation';

  @override
  String get textsUnavailable => 'Texts unavailable';

  @override
  String verseNumberLabel(int num) {
    return 'Verse $num';
  }

  @override
  String get tafsirAlMukhtasarHeader => 'TAFSIR · AL-MUKHTASAR';

  @override
  String get arabicLangLabel => 'Arabic';

  @override
  String get phoneticLangLabel => 'Phonetic';

  @override
  String get frenchLangLabel => 'French';

  @override
  String verseOfTotal(int current, int total) {
    return 'Verse $current of $total';
  }

  @override
  String get letterDetailPositionsTitle => 'The 4 positions in the word';

  @override
  String get shortVowelsShortTitle => 'Short vowels (Harakat)';

  @override
  String get longVowelsShortTitle => 'Long vowels (Madd)';

  @override
  String get shaddaShortTitle => 'Shadda (Doubled consonant)';

  @override
  String letterIndexOfTotal(int id, int total) {
    return 'Letter $id / $total';
  }

  @override
  String phoneticSoundLabel(String phonetic) {
    return 'Sound: [$phonetic]';
  }

  @override
  String get nonConnectorLetterNote =>
      'Non-joining letter: never connects to the following letter.';

  @override
  String get posIsolatedLabel => 'Isolated';

  @override
  String get posIsolatedHint => 'Alone';

  @override
  String get posInitialLabel => 'Initial';

  @override
  String get posInitialHint => 'Start';

  @override
  String get posMedialLabel => 'Medial';

  @override
  String get posMedialHint => 'Middle';

  @override
  String get posFinalLabel => 'Final';

  @override
  String get posFinalHint => 'End';

  @override
  String get previousLabel => 'Previous';

  @override
  String get nextLabel => 'Next';

  @override
  String get hadithsLoadError => 'Error loading Hadiths.';

  @override
  String get hadithsSearchError => 'No results or connection error.';

  @override
  String get searchHadithHint => 'Search a topic (e.g. fasting...)';

  @override
  String get noHadithFound => 'No Hadith found.';

  @override
  String get copyHadithTooltip => 'Copy hadith';

  @override
  String get hadithCopiedSnack => 'Hadith copied';

  @override
  String get explanationLabel => 'Explanation';

  @override
  String get tafsirLoadError => 'Unable to load Tafsir for this surah.';

  @override
  String get tafsirEditionLoadError => 'Unable to load this Tafsir edition.';

  @override
  String get englishLangLabel => 'English';

  @override
  String get searchSurahEllipsis => 'Search a surah...';

  @override
  String get verseSearchHint => 'Verse # or keyword...';

  @override
  String get retryLabel => 'Retry';

  @override
  String get noMatchingVerse => 'No matching verse.';

  @override
  String get tafsirUnavailableForVerse => 'Tafsir unavailable for this verse.';

  @override
  String get copyTooltip => 'Copy';

  @override
  String get verseAndTafsirCopiedSnack => 'Verse and Tafsir copied';

  @override
  String get tafsirCapsHeader => 'TAFSIR';

  @override
  String get hifzTabMemorize => 'Memorize';

  @override
  String get hifzTabQuiz => 'Quiz';

  @override
  String get hifzTabReviews => 'Reviews';

  @override
  String get versesLoadError => 'Unable to load verses. Check your connection.';

  @override
  String get hifzScreenTitle => 'Memorization';

  @override
  String get verseAudioError => 'Unable to play verse audio.';

  @override
  String memorizedProgressCount(int mem, int total) {
    return '$mem / $total verses memorized';
  }

  @override
  String pagesRangeLabel(String start, String end) {
    return 'Pages $start–$end';
  }

  @override
  String revelationOrderLabel(String order) {
    return 'Rev. #$order';
  }

  @override
  String get maskVisible => 'Visible';

  @override
  String get maskHints => 'Hints';

  @override
  String get maskHidden => 'Hidden';

  @override
  String get simpleArabicLabel => 'Simple';

  @override
  String get translationLangTooltip => 'Translation language';

  @override
  String get hideTranslation => 'Hide translation';

  @override
  String get showTranslation => 'Show translation';

  @override
  String verseIndexOfTotal(int current, int total) {
    return 'Verse $current / $total';
  }

  @override
  String get sajdahObligatory => 'Obligatory Sajdah';

  @override
  String get sajdahRecommended => 'Recommended Sajdah';

  @override
  String get hideTafsir => 'Hide Tafsir';

  @override
  String showTafsirCount(int count) {
    return 'Show Tafsir ($count)';
  }

  @override
  String get pauseLabel => 'Pause';

  @override
  String repeatProgress(int count, int target) {
    return 'Repeat $count/$target';
  }

  @override
  String get scheduledReview12h => 'Scheduled for review (12h)';

  @override
  String get needsReviewLabel => 'Review';

  @override
  String get reviewedLabel => 'Reviewed';

  @override
  String get memorizedLabel => 'Memorized';

  @override
  String get quizMinVersesMsg =>
      'Select a surah with at least 4 verses to start the quiz.';

  @override
  String quizScoreLabel(int score, int total) {
    return 'Score: $score / $total';
  }

  @override
  String get anotherQuestionLabel => 'Another question';

  @override
  String get quizPromptNextVerse => 'WHAT IS THE NEXT VERSE?';

  @override
  String get quizPromptTranslation => 'WHICH TRANSLATION MATCHES?';

  @override
  String get nextQuestionLabel => 'Next question';

  @override
  String get randomVerseTitle => 'Random verse (Jaloot)';

  @override
  String get drawVerseLabel => 'Draw a verse';

  @override
  String get memorizedVersesStat => 'Memorized verses';

  @override
  String get toReviewTodayStat => 'To review today';

  @override
  String get reviewsEmptyHint =>
      'Mark verses as \"Memorized\" in the Memorize tab to enable spaced repetition.';

  @override
  String get toReviewNowHeader => 'TO REVIEW NOW';

  @override
  String get memorizedVersesHeader => 'MEMORIZED VERSES';

  @override
  String surahVerseLabel(String surah, int verse) {
    return '$surah · Verse $verse';
  }

  @override
  String get reviewDueLabel => 'Review due';

  @override
  String srsLevelLabel(int level) {
    return 'SRS Level $level';
  }
}
