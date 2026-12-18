// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get letters => '২৮টি বর্ণ, স্বরচিহ্ন ও সংযুক্তি';

  @override
  String get slow => 'ধীর';

  @override
  String get normal => 'স্বাভাবিক';

  @override
  String get alphabet => 'বর্ণমালা';

  @override
  String get vowels => 'স্বরচিহ্ন';

  @override
  String get assembly => 'সংযুক্তি';

  @override
  String get allLetters => 'সব (২৮)';

  @override
  String get nonConnectors => 'অসংযুক্ত (৬)';

  @override
  String get nonConnectingLettersRule =>
      'এই ৬টি বর্ণ (ا, د, ذ, ر, ز, و) কখনোই পরবর্তী বর্ণের সাথে যুক্ত হয় না।';

  @override
  String get tapLetterHint =>
      '৪টি রূপ, স্বরচিহ্ন দেখতে এবং উচ্চারণ শুনতে একটি বর্ণে ট্যাপ করুন।';

  @override
  String get chooseLetterVowelsPrompt =>
      'সব স্বরচিহ্ন পরীক্ষা করতে একটি বর্ণ বেছে নিন:';

  @override
  String get learnToRead => 'পড়তে শিখুন';

  @override
  String get shortVowelsTitle => 'হ্রস্ব স্বরচিহ্ন (হারাকাত / التشكيل)';

  @override
  String get shortVowelsSubtitle => 'বর্ণের উপরে বা নিচে ব্যবহৃত চিহ্ন।';

  @override
  String get fathaLabel => 'ফাতহা (ـَ)';

  @override
  String get fathaSound => 'হ্রস্ব [আ] ধ্বনি';

  @override
  String get kasraLabel => 'কাসরা (ـِ)';

  @override
  String get kasraSound => 'হ্রস্ব [ই] ধ্বনি';

  @override
  String get dammaLabel => 'দাম্মা (ـُ)';

  @override
  String get dammaSound => 'হ্রস্ব [উ] ধ্বনি';

  @override
  String get sukunLabel => 'সুকুন (ـْ)';

  @override
  String get sukunSound => 'স্বরবিহীন ব্যঞ্জন';

  @override
  String get longVowelsTitle => 'দীর্ঘ স্বর (মাদ্দ — স্তর ২)';

  @override
  String get longVowelsSubtitle => 'ا, ي বা و দিয়ে ধ্বনি দীর্ঘ করা।';

  @override
  String get maddAlifLabel => 'মাদ্দ আলিফ';

  @override
  String get maddAlifSound => 'দীর্ঘ [আ] ধ্বনি';

  @override
  String get maddYaLabel => 'মাদ্দ ইয়া';

  @override
  String get maddYaSound => 'দীর্ঘ [ঈ] ধ্বনি';

  @override
  String get maddWawLabel => 'মাদ্দ ওয়াও';

  @override
  String get maddWawSound => 'দীর্ঘ [ঊ] ধ্বনি';

  @override
  String get tanweenTitle => 'তানউইন (শব্দের শেষে দ্বৈত স্বর)';

  @override
  String get tanweenSubtitle => 'শব্দের শেষে নাসিক্য [ন] ধ্বনি যোগ করে।';

  @override
  String get fathatanLabel => 'ফাতহাতান (ـً)';

  @override
  String get fathatanSound => '[আন] ধ্বনি';

  @override
  String get kasratanLabel => 'কাসরাতান (ـٍ)';

  @override
  String get kasratanSound => '[ইন] ধ্বনি';

  @override
  String get dammatanLabel => 'দাম্মাতান (ـٌ)';

  @override
  String get dammatanSound => '[উন] ধ্বনি';

  @override
  String get shaddaTitle => 'শাদ্দাহ (ـّ — দ্বিত্ব ব্যঞ্জন)';

  @override
  String get shaddaSubtitle => 'ব্যঞ্জনবর্ণের উচ্চারণে জোর দ্বিগুণ করে।';

  @override
  String get shaddaFathaLabel => 'শাদ্দাহ + ফাতহা';

  @override
  String get shaddaFathaSound => 'দ্বিত্ব + [আ]';

  @override
  String get shaddaKasraLabel => 'শাদ্দাহ + কাসরা';

  @override
  String get shaddaKasraSound => 'দ্বিত্ব + [ই]';

  @override
  String get shaddaDammaLabel => 'শাদ্দাহ + দাম্মা';

  @override
  String get shaddaDammaSound => 'দ্বিত্ব + [উ]';

  @override
  String get progressiveWordsTitle => 'ধারাবাহিক শব্দ (অক্ষর → যুক্ত শব্দ)';

  @override
  String get allFilter => 'সব';

  @override
  String levelLabel(int level) {
    return 'স্তর $level';
  }

  @override
  String get listenWord => 'শব্দটি শুনুন';

  @override
  String get step1TapSyllables => 'ধাপ ১ — প্রতিটি অংশে ট্যাপ করুন:';

  @override
  String get step2AssembleWord => 'ধাপ ২ — শব্দটি গঠন করুন';

  @override
  String get freeAssemblerTitle => 'মুক্ত শব্দ গঠন কর্মশালা';

  @override
  String get freeAssemblerSubtitle =>
      'শব্দ কীভাবে গঠিত হয় দেখতে একটি স্বরচিহ্ন বেছে বর্ণ যোগ করুন।';

  @override
  String get speakTooltip => 'শুনুন';

  @override
  String get clearTooltip => 'মুছুন';

  @override
  String get tapLettersBelowHint => 'নিচের বর্ণগুলোতে ট্যাপ করুন';

  @override
  String get navHome => 'হোম';

  @override
  String get navSurahs => 'সূরা';

  @override
  String get navFavorites => 'প্রিয়';

  @override
  String get navHadiths => 'হাদিস';

  @override
  String get navMore => 'আরও';

  @override
  String get welcomeTagline => 'কুরআন · তিলাওয়াত · হাদিস';

  @override
  String get welcomeSubtitle => 'শুনুন। চিন্তা করুন। সুন্দর জীবন গড়ুন।';

  @override
  String get welcomeReminderLabel => 'দিনের স্মরণ';

  @override
  String get welcomeQuote =>
      '«আর নিশ্চয়ই আমি কুরআনকে উপদেশ গ্রহণের জন্য সহজ করে দিয়েছি।»';

  @override
  String get welcomeQuoteSource => 'সূরা আল-কামার · ৫৪:১৭';

  @override
  String get welcomeStartListening => 'শোনা শুরু করুন';

  @override
  String get homeResumeTitle => 'চালিয়ে যান';

  @override
  String get homeNextTitle => 'পরবর্তীতে শুনুন';

  @override
  String get homeGreeting => 'আস-সালামু আলাইকুম';

  @override
  String get changeLanguageTooltip => 'ভাষা পরিবর্তন করুন';

  @override
  String get homeSearchHint => 'সূরা বা নম্বর খুঁজুন...';

  @override
  String get statusNowPlaying => 'এখন চলছে';

  @override
  String get statusDiscover => 'আবিষ্কার করুন';

  @override
  String surahNumberLabel(String number) {
    return 'সূরা $number';
  }

  @override
  String get openPlayer => 'প্লেয়ার খুলুন';

  @override
  String get listen => 'শুনুন';

  @override
  String get memorizeTitle => 'মুখস্থ';

  @override
  String get memorizeSubtitleShort => 'হিফজ, লুকানো ও কুইজ';

  @override
  String get tafsirTitleShort => 'তাফসির';

  @override
  String get tafsirSubtitleShort => 'ফরাসি, আরবি ও ইংরেজি';

  @override
  String get recitersTitle => 'কারীগণ';

  @override
  String voicesAvailableCount(int count) {
    return '$countটি কণ্ঠ উপলব্ধ';
  }

  @override
  String get offlineTitle => 'অফলাইন';

  @override
  String get savedSurahsSubtitle => 'সংরক্ষিত সূরা';

  @override
  String get learnArabicAlphabetTitle => 'আরবি বর্ণমালা শিখুন';

  @override
  String get learnArabicAlphabetSubtitle =>
      '২৮টি বর্ণ, ৪টি রূপ, স্বরচিহ্ন ও সংযুক্তি';

  @override
  String get verseOfDayLabel => 'দিনের আয়াত';

  @override
  String get verseOfDayQuote =>
      '«জেনে রাখো, আল্লাহর স্মরণেই অন্তর প্রশান্তি লাভ করে।»';

  @override
  String get verseOfDaySource => 'সূরা আর-রা\'দ · ১৩:২৮';

  @override
  String get seeAll => 'সব দেখুন';

  @override
  String get themeLight => 'হালকা';

  @override
  String get themeDark => 'গাঢ়';

  @override
  String get themeSystem => 'সিস্টেম';

  @override
  String get moreAppSubtitle => 'অডিও কুরআন ও হাদিস';

  @override
  String get moreSectionLibrary => 'লাইব্রেরি ও পছন্দসমূহ';

  @override
  String get moreMemorizationTitle => 'মুখস্থ ও হিফজ';

  @override
  String get moreMemorizationSubtitle =>
      'বিরতি দিয়ে পুনরাবৃত্তি, লুকানো ও কুইজ';

  @override
  String get moreTafsirTitle => 'সূরা ও আয়াতের তাফসির';

  @override
  String get moreTafsirSubtitle => 'ফরাসি (আল-মুখতাসার), আরবি ও ইংরেজি';

  @override
  String get moreLearnArabicTitle => 'আরবি পড়া শিখুন';

  @override
  String get chooseVoice => 'একজন কারী বেছে নিন';

  @override
  String get moreOfflineDownloadsTitle => 'অফলাইন ডাউনলোড';

  @override
  String get moreOfflineDownloadsSubtitle => 'সংরক্ষিত সূরা পরিচালনা করুন';

  @override
  String get appearanceTitle => 'চেহারা';

  @override
  String get languageTitle => 'ভাষা';

  @override
  String get notificationsTitle => 'বিজ্ঞপ্তি';

  @override
  String get notificationsSubtitle => 'সতর্কতা পরিচালনা করুন';

  @override
  String get aboutSectionTitle => 'সম্পর্কে';

  @override
  String get aboutRatilni => 'রাতিলনি সম্পর্কে';

  @override
  String get privacyPolicy => 'গোপনীয়তা নীতি';

  @override
  String get rateApp => 'অ্যাপটি মূল্যায়ন করুন';

  @override
  String get chooseLanguageTitle => 'ভাষা বেছে নিন';

  @override
  String get makkiTab => 'মাক্কী';

  @override
  String get madaniTab => 'মাদানী';

  @override
  String get searchSurahHint => 'সূরার নাম বা নম্বর';

  @override
  String get noSurahFound => 'কোনো সূরা পাওয়া যায়নি';

  @override
  String get tryAnotherSearch => 'অন্য নাম বা নম্বর দিয়ে চেষ্টা করুন।';

  @override
  String get myFavoritesTitle => 'আমার প্রিয় তালিকা';

  @override
  String surahsCountTab(int count) {
    return 'সূরা ($count)';
  }

  @override
  String recitersCountTab(int count) {
    return 'কারী ($count)';
  }

  @override
  String get noFavoriteSurahTitle => 'কোনো প্রিয় সূরা নেই';

  @override
  String get noFavoriteSurahSubtitle =>
      'এখানে আপনার প্রিয় সূরাগুলো পেতে প্লেয়ারে হার্ট আইকনে ট্যাপ করুন।';

  @override
  String savedSurahsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সূরা সংরক্ষিত',
      one: '১টি সূরা সংরক্ষিত',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteReciterTitle => 'কোনো প্রিয় কারী নেই';

  @override
  String get noFavoriteReciterSubtitle =>
      'দ্রুত খুঁজে পেতে কারীর হার্ট আইকনে ট্যাপ করুন।';

  @override
  String reciterSelectedSnack(String name) {
    return '$name নির্বাচিত হয়েছে';
  }

  @override
  String get makkiLabel => 'মাক্কী';

  @override
  String get madaniLabel => 'মাদানী';

  @override
  String pageShort(int page) {
    return 'পৃ.$page';
  }

  @override
  String get deleteDownloadTitle => 'ডাউনলোড মুছবেন?';

  @override
  String deleteDownloadMessage(String surah, String reciter) {
    return '$surah ($reciter) আর অফলাইনে পাওয়া যাবে না।';
  }

  @override
  String get cancel => 'বাতিল';

  @override
  String get delete => 'মুছুন';

  @override
  String downloadDeletedSnack(String surah) {
    return '$surah মুছে ফেলা হয়েছে।';
  }

  @override
  String get noDownloadsTitle => 'কোনো ডাউনলোড করা সূরা নেই';

  @override
  String get noDownloadsSubtitle =>
      'অফলাইনে শুনতে প্লেয়ার থেকে সূরা ডাউনলোড করুন।';

  @override
  String get searchReciterHint => 'কারী খুঁজুন';

  @override
  String get surahFilterLabel => 'সূরা';

  @override
  String get rewayaFilterLabel => 'তিলাওয়াত';

  @override
  String get noReciterFound => 'কোনো কারী পাওয়া যায়নি';

  @override
  String get clearFilters => 'ফিল্টার মুছুন';

  @override
  String get chooseSurahTitle => 'একটি সূরা বেছে নিন';

  @override
  String get chooseRewayaTitle => 'একটি রেওয়ায়াত বেছে নিন';

  @override
  String get noFilterItemsAvailable => 'এই ফিল্টারের জন্য কোনো আইটেম নেই।';

  @override
  String get alreadyDownloadedSnack => 'ইতিমধ্যে ডাউনলোড করা হয়েছে!';

  @override
  String get downloadCompleteSnack => 'ডাউনলোড সম্পন্ন হয়েছে!';

  @override
  String get downloadErrorSnack => 'ডাউনলোড ত্রুটি';

  @override
  String get nowPlayingLabel => 'এখন চলছে';

  @override
  String get selectSurahPlaceholder => 'একটি সূরা বেছে নিন';

  @override
  String get textModeLabel => 'পাঠ্য';

  @override
  String get coverModeLabel => 'কভার';

  @override
  String get noSurahPlaceholder => 'কোনো সূরা নেই';

  @override
  String get selectReciterPlaceholder => 'একজন কারী বেছে নিন';

  @override
  String speedLabel(String speed) {
    return 'গতি ${speed}x';
  }

  @override
  String get timerLabel => 'টাইমার';

  @override
  String get timerFeatureName => 'টাইমার';

  @override
  String get translationLabel => 'অনুবাদ';

  @override
  String comingSoonMessage(String feature) {
    return '$feature শীঘ্রই আসছে।';
  }

  @override
  String get downloadLabel => 'ডাউনলোড';

  @override
  String get downloadedLabel => 'ডাউনলোডকৃত';

  @override
  String get textAndTranslationTitle => 'পাঠ্য ও অনুবাদ';

  @override
  String get textsUnavailable => 'পাঠ্য উপলব্ধ নয়';

  @override
  String verseNumberLabel(int num) {
    return 'আয়াত $num';
  }

  @override
  String get tafsirAlMukhtasarHeader => 'তাফসির · আল-মুখতাসার';

  @override
  String get arabicLangLabel => 'আরবি';

  @override
  String get phoneticLangLabel => 'উচ্চারণ';

  @override
  String get frenchLangLabel => 'ফরাসি';

  @override
  String verseOfTotal(int current, int total) {
    return 'আয়াত $current / $total';
  }

  @override
  String get letterDetailPositionsTitle => 'শব্দে ৪টি অবস্থান';

  @override
  String get shortVowelsShortTitle => 'হ্রস্ব স্বরচিহ্ন (হারাকাত)';

  @override
  String get longVowelsShortTitle => 'দীর্ঘ স্বর (মাদ্দ)';

  @override
  String get shaddaShortTitle => 'শাদ্দাহ (দ্বিত্ব ব্যঞ্জন)';

  @override
  String letterIndexOfTotal(int id, int total) {
    return 'বর্ণ $id / $total';
  }

  @override
  String phoneticSoundLabel(String phonetic) {
    return 'উচ্চারণ: [$phonetic]';
  }

  @override
  String get nonConnectorLetterNote =>
      'অসংযুক্ত বর্ণ: পরবর্তী বর্ণের সাথে কখনো যুক্ত হয় না।';

  @override
  String get posIsolatedLabel => 'বিচ্ছিন্ন';

  @override
  String get posIsolatedHint => 'একক';

  @override
  String get posInitialLabel => 'প্রারম্ভিক';

  @override
  String get posInitialHint => 'শুরু';

  @override
  String get posMedialLabel => 'মধ্যবর্তী';

  @override
  String get posMedialHint => 'মাঝে';

  @override
  String get posFinalLabel => 'অন্তিম';

  @override
  String get posFinalHint => 'শেষ';

  @override
  String get previousLabel => 'পূর্ববর্তী';

  @override
  String get nextLabel => 'পরবর্তী';

  @override
  String get hadithsLoadError => 'হাদিস লোড করতে ত্রুটি হয়েছে।';

  @override
  String get hadithsSearchError => 'কোনো ফলাফল নেই বা সংযোগ ত্রুটি।';

  @override
  String get searchHadithHint => 'বিষয় খুঁজুন (যেমন: রোজা...)';

  @override
  String get noHadithFound => 'কোনো হাদিস পাওয়া যায়নি।';

  @override
  String get copyHadithTooltip => 'হাদিস কপি করুন';

  @override
  String get hadithCopiedSnack => 'হাদিস কপি হয়েছে';

  @override
  String get explanationLabel => 'ব্যাখ্যা';

  @override
  String get tafsirLoadError => 'এই সূরার তাফসির লোড করা যায়নি।';

  @override
  String get tafsirEditionLoadError => 'তাফসিরের এই সংস্করণ লোড করা যায়নি।';

  @override
  String get englishLangLabel => 'ইংরেজি';

  @override
  String get searchSurahEllipsis => 'সূরা খুঁজুন...';

  @override
  String get verseSearchHint => 'আয়াত নং বা শব্দ...';

  @override
  String get retryLabel => 'আবার চেষ্টা করুন';

  @override
  String get noMatchingVerse => 'কোনো মিল পাওয়া যায়নি।';

  @override
  String get tafsirUnavailableForVerse => 'এই আয়াতের তাফসির উপলব্ধ নয়।';

  @override
  String get copyTooltip => 'কপি করুন';

  @override
  String get verseAndTafsirCopiedSnack => 'আয়াত ও তাফসির কপি হয়েছে';

  @override
  String get tafsirCapsHeader => 'তাফসির';

  @override
  String get hifzTabMemorize => 'মুখস্থ';

  @override
  String get hifzTabQuiz => 'কুইজ';

  @override
  String get hifzTabReviews => 'পুনরাবৃত্তি';

  @override
  String get versesLoadError => 'আয়াত লোড করা যায়নি। সংযোগ পরীক্ষা করুন।';

  @override
  String get hifzScreenTitle => 'মুখস্থকরণ';

  @override
  String get verseAudioError => 'আয়াতের অডিও চালানো যায়নি।';

  @override
  String memorizedProgressCount(int mem, int total) {
    return '$mem / $total আয়াত মুখস্থ';
  }

  @override
  String pagesRangeLabel(String start, String end) {
    return 'পৃষ্ঠা $start–$end';
  }

  @override
  String revelationOrderLabel(String order) {
    return 'অবতরণ #$order';
  }

  @override
  String get maskVisible => 'দৃশ্যমান';

  @override
  String get maskHints => 'ইঙ্গিত';

  @override
  String get maskHidden => 'লুকানো';

  @override
  String get simpleArabicLabel => 'সহজ';

  @override
  String get translationLangTooltip => 'অনুবাদের ভাষা';

  @override
  String get hideTranslation => 'অনুবাদ লুকান';

  @override
  String get showTranslation => 'অনুবাদ দেখান';

  @override
  String verseIndexOfTotal(int current, int total) {
    return 'আয়াত $current / $total';
  }

  @override
  String get sajdahObligatory => 'ওয়াজিব সিজদাহ';

  @override
  String get sajdahRecommended => 'মুস্তাহাব সিজদাহ';

  @override
  String get hideTafsir => 'তাফসির লুকান';

  @override
  String showTafsirCount(int count) {
    return 'তাফসির দেখুন ($count)';
  }

  @override
  String get pauseLabel => 'বিরতি';

  @override
  String repeatProgress(int count, int target) {
    return 'পুনরাবৃত্তি $count/$target';
  }

  @override
  String get scheduledReview12h => 'পুনরাবৃত্তির জন্য নির্ধারিত (১২ ঘণ্টা)';

  @override
  String get needsReviewLabel => 'পুনরাবৃত্তি';

  @override
  String get reviewedLabel => 'পুনরাবৃত্ত';

  @override
  String get memorizedLabel => 'মুখস্থ';

  @override
  String get quizMinVersesMsg =>
      'কুইজ শুরু করতে অন্তত ৪টি আয়াত বিশিষ্ট একটি সূরা বেছে নিন।';

  @override
  String quizScoreLabel(int score, int total) {
    return 'স্কোর: $score / $total';
  }

  @override
  String get anotherQuestionLabel => 'অন্য প্রশ্ন';

  @override
  String get quizPromptNextVerse => 'পরবর্তী আয়াত কোনটি?';

  @override
  String get quizPromptTranslation => 'কোন অনুবাদটি সঠিক?';

  @override
  String get nextQuestionLabel => 'পরবর্তী প্রশ্ন';

  @override
  String get randomVerseTitle => 'এলোমেলো আয়াত (Jaloot)';

  @override
  String get drawVerseLabel => 'আয়াত তুলুন';

  @override
  String get memorizedVersesStat => 'মুখস্থ আয়াত';

  @override
  String get toReviewTodayStat => 'আজ পুনরাবৃত্তি';

  @override
  String get reviewsEmptyHint =>
      'বিরতি দিয়ে পুনরাবৃত্তি চালু করতে মুখস্থ ট্যাবে আয়াতগুলোকে «মুখস্থ» হিসেবে চিহ্নিত করুন।';

  @override
  String get toReviewNowHeader => 'এখন পুনরাবৃত্তি করুন';

  @override
  String get memorizedVersesHeader => 'মুখস্থ আয়াতসমূহ';

  @override
  String surahVerseLabel(String surah, int verse) {
    return '$surah · আয়াত $verse';
  }

  @override
  String get reviewDueLabel => 'পুনরাবৃত্তির সময় হয়েছে';

  @override
  String srsLevelLabel(int level) {
    return 'SRS স্তর $level';
  }
}
