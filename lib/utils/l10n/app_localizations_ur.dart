// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get letters => '28 حروف، حرکات اور جوڑ';

  @override
  String get slow => 'آہستہ';

  @override
  String get normal => 'عام';

  @override
  String get alphabet => 'حروفِ تہجی';

  @override
  String get vowels => 'حرکات';

  @override
  String get assembly => 'جوڑ';

  @override
  String get allLetters => 'تمام (28)';

  @override
  String get nonConnectors => 'غیر متصل (6)';

  @override
  String get nonConnectingLettersRule =>
      'یہ 6 حروف (ا، د، ذ، ر، ز، و) کبھی اگلے حرف سے نہیں جڑتے۔';

  @override
  String get tapLetterHint =>
      'کسی حرف کی 4 شکلیں، حرکات دیکھنے اور سننے کے لیے اس پر ٹیپ کریں۔';

  @override
  String get chooseLetterVowelsPrompt =>
      'اس کی تمام حرکات آزمانے کے لیے ایک حرف منتخب کریں:';

  @override
  String get learnToRead => 'پڑھنا سیکھیں';

  @override
  String get shortVowelsTitle => 'مختصر حرکات (التشکیل)';

  @override
  String get shortVowelsSubtitle => 'حرف کے اوپر یا نیچے لگنے والی علامات۔';

  @override
  String get fathaLabel => 'زبر / فتحہ (ـَ)';

  @override
  String get fathaSound => 'مختصر [اَ] آواز';

  @override
  String get kasraLabel => 'زیر / کسرہ (ـِ)';

  @override
  String get kasraSound => 'مختصر [اِ] آواز';

  @override
  String get dammaLabel => 'پیش / ضمہ (ـُ)';

  @override
  String get dammaSound => 'مختصر [اُ] آواز';

  @override
  String get sukunLabel => 'سکون / جزم (ـْ)';

  @override
  String get sukunSound => 'ساکن حرف';

  @override
  String get longVowelsTitle => 'حروفِ مد (سطح 2)';

  @override
  String get longVowelsSubtitle => 'ا، ی یا و کے ساتھ آواز کو لمبا کرنا۔';

  @override
  String get maddAlifLabel => 'مد الف';

  @override
  String get maddAlifSound => 'لمبی [آ] آواز';

  @override
  String get maddYaLabel => 'مد یا';

  @override
  String get maddYaSound => 'لمبی [ای] آواز';

  @override
  String get maddWawLabel => 'مد واو';

  @override
  String get maddWawSound => 'لمبی [او] آواز';

  @override
  String get tanweenTitle => 'تنوین (لفظ کے آخر میں دوہری حرکت)';

  @override
  String get tanweenSubtitle =>
      'لفظ کے آخر میں نون ساکن [ن] کی آواز شامل کرتا ہے۔';

  @override
  String get fathatanLabel => 'دو زبر (ـً)';

  @override
  String get fathatanSound => '[اَن] آواز';

  @override
  String get kasratanLabel => 'دو زیر (ـٍ)';

  @override
  String get kasratanSound => '[اِن] آواز';

  @override
  String get dammatanLabel => 'دو پیش (ـٌ)';

  @override
  String get dammatanSound => '[اُن] آواز';

  @override
  String get shaddaTitle => 'تشدید (ـّ — دوہرا حرف)';

  @override
  String get shaddaSubtitle => 'حرف پر زور کو دوگنا کرتا ہے۔';

  @override
  String get shaddaFathaLabel => 'تشدید + زبر';

  @override
  String get shaddaFathaSound => 'تشدید + [اَ]';

  @override
  String get shaddaKasraLabel => 'تشدید + زیر';

  @override
  String get shaddaKasraSound => 'تشدید + [اِ]';

  @override
  String get shaddaDammaLabel => 'تشدید + پیش';

  @override
  String get shaddaDammaSound => 'تشدید + [اُ]';

  @override
  String get progressiveWordsTitle => 'تدریجی الفاظ (ارکان ← جڑا ہوا لفظ)';

  @override
  String get allFilter => 'تمام';

  @override
  String levelLabel(int level) {
    return 'سطح $level';
  }

  @override
  String get listenWord => 'لفظ سنیں';

  @override
  String get step1TapSyllables => 'مرحلہ 1 — ہر رکن پر ٹیپ کریں:';

  @override
  String get step2AssembleWord => 'مرحلہ 2 — لفظ جوڑیں';

  @override
  String get freeAssemblerTitle => 'آزاد جوڑ ورکشاپ';

  @override
  String get freeAssemblerSubtitle =>
      'لفظ بنتا دیکھنے کے لیے حرکت منتخب کریں اور حروف شامل کریں۔';

  @override
  String get speakTooltip => 'سنیں';

  @override
  String get clearTooltip => 'صاف کریں';

  @override
  String get tapLettersBelowHint => 'نیچے حروف پر ٹیپ کریں';

  @override
  String get navHome => 'ہوم';

  @override
  String get navSurahs => 'سورتیں';

  @override
  String get navFavorites => 'پسندیدہ';

  @override
  String get navHadiths => 'احادیث';

  @override
  String get navMore => 'مزید';

  @override
  String get welcomeTagline => 'قرآن · تلاوتیں · احادیث';

  @override
  String get welcomeSubtitle => 'سنیں۔ غور کریں۔ بہتر زندگی گزاریں۔';

  @override
  String get welcomeReminderLabel => 'آج کی یاددہانی';

  @override
  String get welcomeQuote =>
      '«اور بے شک ہم نے قرآن کو نصیحت کے لیے آسان کر دیا ہے۔»';

  @override
  String get welcomeQuoteSource => 'سورۃ القمر · 54:17';

  @override
  String get welcomeStartListening => 'سننا شروع کریں';

  @override
  String get homeResumeTitle => 'جاری رکھیں';

  @override
  String get homeNextTitle => 'اگلا سنیں';

  @override
  String get homeGreeting => 'السلام علیکم';

  @override
  String get changeLanguageTooltip => 'زبان تبدیل کریں';

  @override
  String get homeSearchHint => 'سورۃ یا نمبر تلاش کریں...';

  @override
  String get statusNowPlaying => 'ابھی چل رہا ہے';

  @override
  String get statusDiscover => 'دریافت کریں';

  @override
  String surahNumberLabel(String number) {
    return 'سورۃ $number';
  }

  @override
  String get openPlayer => 'پلیئر کھولیں';

  @override
  String get listen => 'سنیں';

  @override
  String get memorizeTitle => 'حفظ';

  @override
  String get memorizeSubtitleShort => 'حفظ، چھپانا اور کوئز';

  @override
  String get tafsirTitleShort => 'تفسیر';

  @override
  String get tafsirSubtitleShort => 'فرانسیسی، عربی اور انگریزی';

  @override
  String get recitersTitle => 'قراء';

  @override
  String voicesAvailableCount(int count) {
    return '$count آوازیں دستیاب ہیں';
  }

  @override
  String get offlineTitle => 'آف لائن';

  @override
  String get savedSurahsSubtitle => 'محفوظ سورتیں';

  @override
  String get learnArabicAlphabetTitle => 'عربی حروفِ تہجی سیکھیں';

  @override
  String get learnArabicAlphabetSubtitle => '28 حروف، 4 اشکال، حرکات اور جوڑ';

  @override
  String get verseOfDayLabel => 'آج کی آیت';

  @override
  String get verseOfDayQuote =>
      '«خبردار! اللہ کے ذکر ہی سے دلوں کو اطمینان ملتا ہے۔»';

  @override
  String get verseOfDaySource => 'سورۃ الرعد · 13:28';

  @override
  String get seeAll => 'سب دیکھیں';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeDark => 'تاریک';

  @override
  String get themeSystem => 'سسٹم';

  @override
  String get moreAppSubtitle => 'آڈیو قرآن اور احادیث';

  @override
  String get moreSectionLibrary => 'لائبریری اور ترجیحات';

  @override
  String get moreMemorizationTitle => 'حفظ اور دہرائی';

  @override
  String get moreMemorizationSubtitle => 'وقفے سے دہرائی، چھپانا اور کوئز';

  @override
  String get moreTafsirTitle => 'سورتوں اور آیات کی تفسیر';

  @override
  String get moreTafsirSubtitle => 'فرانسیسی (المختصر)، عربی اور انگریزی';

  @override
  String get moreLearnArabicTitle => 'عربی پڑھنا سیکھیں';

  @override
  String get chooseVoice => 'قاری منتخب کریں';

  @override
  String get moreOfflineDownloadsTitle => 'آف لائن ڈاؤن لوڈز';

  @override
  String get moreOfflineDownloadsSubtitle => 'محفوظ سورتوں کا انتظام';

  @override
  String get appearanceTitle => 'ظاہری شکل';

  @override
  String get languageTitle => 'زبان';

  @override
  String get notificationsTitle => 'اطلاعات';

  @override
  String get notificationsSubtitle => 'الرٹس کا انتظام';

  @override
  String get aboutSectionTitle => 'تعارف';

  @override
  String get aboutRatilni => 'رتلنی کے بارے میں';

  @override
  String get privacyPolicy => 'رازداری کی پالیسی';

  @override
  String get rateApp => 'ایپ کی درجہ بندی کریں';

  @override
  String get chooseLanguageTitle => 'زبان منتخب کریں';

  @override
  String get makkiTab => 'مکی';

  @override
  String get madaniTab => 'مدنی';

  @override
  String get searchSurahHint => 'سورۃ کا نام یا نمبر';

  @override
  String get noSurahFound => 'کوئی سورۃ نہیں ملی';

  @override
  String get tryAnotherSearch => 'دوسرا نام یا نمبر آزمائیں۔';

  @override
  String get myFavoritesTitle => 'میرے پسندیدہ';

  @override
  String surahsCountTab(int count) {
    return 'سورتیں ($count)';
  }

  @override
  String recitersCountTab(int count) {
    return 'قراء ($count)';
  }

  @override
  String get noFavoriteSurahTitle => 'کوئی پسندیدہ سورۃ نہیں';

  @override
  String get noFavoriteSurahSubtitle =>
      'اپنی پسندیدہ سورتیں یہاں دیکھنے کے لیے پلیئر میں دل پر ٹیپ کریں۔';

  @override
  String savedSurahsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محفوظ سورتیں',
      one: '1 محفوظ سورۃ',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteReciterTitle => 'کوئی پسندیدہ قاری نہیں';

  @override
  String get noFavoriteReciterSubtitle =>
      'یہاں جلدی تلاش کرنے کے لیے قاری کے دل پر ٹیپ کریں۔';

  @override
  String reciterSelectedSnack(String name) {
    return '$name منتخب ہو گیا';
  }

  @override
  String get makkiLabel => 'مکی';

  @override
  String get madaniLabel => 'مدنی';

  @override
  String pageShort(int page) {
    return 'ص.$page';
  }

  @override
  String get deleteDownloadTitle => 'ڈاؤن لوڈ حذف کریں؟';

  @override
  String deleteDownloadMessage(String surah, String reciter) {
    return '$surah ($reciter) اب آف لائن دستیاب نہیں ہوگی۔';
  }

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get delete => 'حذف کریں';

  @override
  String downloadDeletedSnack(String surah) {
    return '$surah حذف ہو گئی۔';
  }

  @override
  String get noDownloadsTitle => 'کوئی ڈاؤن لوڈ شدہ سورۃ نہیں';

  @override
  String get noDownloadsSubtitle =>
      'آف لائن سننے کے لیے پلیئر سے سورتیں ڈاؤن لوڈ کریں۔';

  @override
  String get searchReciterHint => 'قاری تلاش کریں';

  @override
  String get surahFilterLabel => 'سورۃ';

  @override
  String get rewayaFilterLabel => 'روایت';

  @override
  String get noReciterFound => 'کوئی قاری نہیں ملا';

  @override
  String get clearFilters => 'فلٹرز صاف کریں';

  @override
  String get chooseSurahTitle => 'سورۃ منتخب کریں';

  @override
  String get chooseRewayaTitle => 'روایت منتخب کریں';

  @override
  String get noFilterItemsAvailable => 'اس فلٹر کے لیے کوئی آئٹم دستیاب نہیں۔';

  @override
  String get alreadyDownloadedSnack => 'پہلے ہی ڈاؤن لوڈ ہے!';

  @override
  String get downloadCompleteSnack => 'ڈاؤن لوڈ مکمل ہو گیا!';

  @override
  String get downloadErrorSnack => 'ڈاؤن لوڈ میں خرابی';

  @override
  String get nowPlayingLabel => 'ابھی چل رہا ہے';

  @override
  String get selectSurahPlaceholder => 'سورۃ منتخب کریں';

  @override
  String get textModeLabel => 'متن';

  @override
  String get coverModeLabel => 'کور';

  @override
  String get noSurahPlaceholder => 'کوئی سورۃ نہیں';

  @override
  String get selectReciterPlaceholder => 'قاری منتخب کریں';

  @override
  String speedLabel(String speed) {
    return 'رفتار ${speed}x';
  }

  @override
  String get timerLabel => 'ٹائمر';

  @override
  String get timerFeatureName => 'ٹائمر';

  @override
  String get translationLabel => 'ترجمہ';

  @override
  String comingSoonMessage(String feature) {
    return '$feature جلد دستیاب ہوگا۔';
  }

  @override
  String get downloadLabel => 'ڈاؤن لوڈ';

  @override
  String get downloadedLabel => 'ڈاؤن لوڈ شدہ';

  @override
  String get textAndTranslationTitle => 'متن اور ترجمہ';

  @override
  String get textsUnavailable => 'متن دستیاب نہیں';

  @override
  String verseNumberLabel(int num) {
    return 'آیت $num';
  }

  @override
  String get tafsirAlMukhtasarHeader => 'تفسیر · المختصر';

  @override
  String get arabicLangLabel => 'عربی';

  @override
  String get phoneticLangLabel => 'تلفظ';

  @override
  String get frenchLangLabel => 'فرانسیسی';

  @override
  String verseOfTotal(int current, int total) {
    return 'آیت $current از $total';
  }

  @override
  String get letterDetailPositionsTitle => 'لفظ میں 4 مقامات';

  @override
  String get shortVowelsShortTitle => 'مختصر حرکات';

  @override
  String get longVowelsShortTitle => 'حروفِ مد';

  @override
  String get shaddaShortTitle => 'تشدید (دوہرا حرف)';

  @override
  String letterIndexOfTotal(int id, int total) {
    return 'حرف $id / $total';
  }

  @override
  String phoneticSoundLabel(String phonetic) {
    return 'آواز: [$phonetic]';
  }

  @override
  String get nonConnectorLetterNote =>
      'غیر متصل حرف: کبھی اگلے حرف سے نہیں جڑتا۔';

  @override
  String get posIsolatedLabel => 'منفرد';

  @override
  String get posIsolatedHint => 'اکیلا';

  @override
  String get posInitialLabel => 'ابتدائی';

  @override
  String get posInitialHint => 'شروع';

  @override
  String get posMedialLabel => 'درمیانی';

  @override
  String get posMedialHint => 'درمیان';

  @override
  String get posFinalLabel => 'آخری';

  @override
  String get posFinalHint => 'آخر';

  @override
  String get previousLabel => 'پچھلا';

  @override
  String get nextLabel => 'اگلا';

  @override
  String get hadithsLoadError => 'احادیث لوڈ کرنے میں خرابی۔';

  @override
  String get hadithsSearchError => 'کوئی نتیجہ نہیں یا کنکشن کی خرابی۔';

  @override
  String get searchHadithHint => 'موضوع تلاش کریں (مثلاً: روزہ...)';

  @override
  String get noHadithFound => 'کوئی حدیث نہیں ملی۔';

  @override
  String get copyHadithTooltip => 'حدیث کاپی کریں';

  @override
  String get hadithCopiedSnack => 'حدیث کاپی ہو گئی';

  @override
  String get explanationLabel => 'تشریح';

  @override
  String get tafsirLoadError => 'اس سورۃ کی تفسیر لوڈ نہیں ہو سکی۔';

  @override
  String get tafsirEditionLoadError => 'تفسیر کا یہ ایڈیشن لوڈ نہیں ہو سکا۔';

  @override
  String get englishLangLabel => 'انگریزی';

  @override
  String get searchSurahEllipsis => 'سورۃ تلاش کریں...';

  @override
  String get verseSearchHint => 'آیت نمبر یا لفظ...';

  @override
  String get retryLabel => 'دوبارہ کوشش کریں';

  @override
  String get noMatchingVerse => 'کوئی مطابقت رکھنے والی آیت نہیں۔';

  @override
  String get tafsirUnavailableForVerse => 'اس آیت کے لیے تفسیر دستیاب نہیں۔';

  @override
  String get copyTooltip => 'کاپی کریں';

  @override
  String get verseAndTafsirCopiedSnack => 'آیت اور تفسیر کاپی ہو گئیں';

  @override
  String get tafsirCapsHeader => 'تفسیر';

  @override
  String get hifzTabMemorize => 'حفظ';

  @override
  String get hifzTabQuiz => 'کوئز';

  @override
  String get hifzTabReviews => 'دہرائی';

  @override
  String get versesLoadError => 'آیات لوڈ نہیں ہو سکیں۔ اپنا کنکشن چیک کریں۔';

  @override
  String get hifzScreenTitle => 'حفظ';

  @override
  String get verseAudioError => 'آیت کی آڈیو چلائی نہیں جا سکی۔';

  @override
  String memorizedProgressCount(int mem, int total) {
    return '$mem / $total آیات حفظ ہو گئیں';
  }

  @override
  String pagesRangeLabel(String start, String end) {
    return 'صفحات $start–$end';
  }

  @override
  String revelationOrderLabel(String order) {
    return 'نزول #$order';
  }

  @override
  String get maskVisible => 'ظاہر';

  @override
  String get maskHints => 'اشارے';

  @override
  String get maskHidden => 'چھپا';

  @override
  String get simpleArabicLabel => 'سادہ';

  @override
  String get translationLangTooltip => 'ترجمے کی زبان';

  @override
  String get hideTranslation => 'ترجمہ چھپائیں';

  @override
  String get showTranslation => 'ترجمہ دکھائیں';

  @override
  String verseIndexOfTotal(int current, int total) {
    return 'آیت $current / $total';
  }

  @override
  String get sajdahObligatory => 'سجدہ واجب';

  @override
  String get sajdahRecommended => 'سجدہ مستحب';

  @override
  String get hideTafsir => 'تفسیر چھپائیں';

  @override
  String showTafsirCount(int count) {
    return 'تفسیر دیکھیں ($count)';
  }

  @override
  String get pauseLabel => 'وقفہ';

  @override
  String repeatProgress(int count, int target) {
    return 'دہرائیں $count/$target';
  }

  @override
  String get scheduledReview12h => 'دہرائی کے لیے طے شدہ (12 گھنٹے)';

  @override
  String get needsReviewLabel => 'دہرائی';

  @override
  String get reviewedLabel => 'دہرایا گیا';

  @override
  String get memorizedLabel => 'حفظ شدہ';

  @override
  String get quizMinVersesMsg =>
      'کوئز شروع کرنے کے لیے کم از کم 4 آیات والی سورۃ منتخب کریں۔';

  @override
  String quizScoreLabel(int score, int total) {
    return 'اسکور: $score / $total';
  }

  @override
  String get anotherQuestionLabel => 'دوسرا سوال';

  @override
  String get quizPromptNextVerse => 'اگلی آیت کون سی ہے؟';

  @override
  String get quizPromptTranslation => 'کون سا ترجمہ درست ہے؟';

  @override
  String get nextQuestionLabel => 'اگلا سوال';

  @override
  String get randomVerseTitle => 'بے ترتیب آیت (Jaloot)';

  @override
  String get drawVerseLabel => 'آیت نکالیں';

  @override
  String get memorizedVersesStat => 'حفظ شدہ آیات';

  @override
  String get toReviewTodayStat => 'آج دہرانے کے لیے';

  @override
  String get reviewsEmptyHint =>
      'وقفے سے دہرائی فعال کرنے کے لیے حفظ ٹیب میں آیات کو «حفظ شدہ» نشان زد کریں۔';

  @override
  String get toReviewNowHeader => 'ابھی دہرائیں';

  @override
  String get memorizedVersesHeader => 'حفظ شدہ آیات';

  @override
  String surahVerseLabel(String surah, int verse) {
    return '$surah · آیت $verse';
  }

  @override
  String get reviewDueLabel => 'دہرائی کا وقت';

  @override
  String srsLevelLabel(int level) {
    return 'SRS سطح $level';
  }
}
