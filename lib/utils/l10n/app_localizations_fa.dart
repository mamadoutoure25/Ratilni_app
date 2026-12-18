// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get letters => '۲۸ حرف، حرکات و اتصال';

  @override
  String get slow => 'آهسته';

  @override
  String get normal => 'عادی';

  @override
  String get alphabet => 'الفبا';

  @override
  String get vowels => 'حرکات';

  @override
  String get assembly => 'اتصال';

  @override
  String get allLetters => 'همه (۲۸)';

  @override
  String get nonConnectors => 'ناپیوسته (۶)';

  @override
  String get nonConnectingLettersRule =>
      'این ۶ حرف (ا، د، ذ، ر، ز، و) هرگز به حرف بعدی متصل نمی‌شوند.';

  @override
  String get tapLetterHint =>
      'برای دیدن ۴ شکل، حرکات و شنیدن صدا روی یک حرف بزنید.';

  @override
  String get chooseLetterVowelsPrompt =>
      'برای آزمایش تمام حرکات یک حرف را انتخاب کنید:';

  @override
  String get learnToRead => 'یادگیری خواندن';

  @override
  String get shortVowelsTitle => 'حرکات کوتاه (التشکیل)';

  @override
  String get shortVowelsSubtitle =>
      'نشانه‌هایی که بالا یا پایین حرف قرار می‌گیرند.';

  @override
  String get fathaLabel => 'فتحه (ـَ)';

  @override
  String get fathaSound => 'صدای کوتاه [اَ]';

  @override
  String get kasraLabel => 'کسره (ـِ)';

  @override
  String get kasraSound => 'صدای کوتاه [اِ]';

  @override
  String get dammaLabel => 'ضمه (ـُ)';

  @override
  String get dammaSound => 'صدای کوتاه [اُ]';

  @override
  String get sukunLabel => 'سکون (ـْ)';

  @override
  String get sukunSound => 'حرف ساکن';

  @override
  String get longVowelsTitle => 'حروف مد (سطح ۲)';

  @override
  String get longVowelsSubtitle => 'کشیدن صدا با ا، ی یا و.';

  @override
  String get maddAlifLabel => 'مد الف';

  @override
  String get maddAlifSound => 'صدای کشیده [آ]';

  @override
  String get maddYaLabel => 'مد یا';

  @override
  String get maddYaSound => 'صدای کشیده [ای]';

  @override
  String get maddWawLabel => 'مد واو';

  @override
  String get maddWawSound => 'صدای کشیده [او]';

  @override
  String get tanweenTitle => 'تنوین (حرکت دوگانه پایانی)';

  @override
  String get tanweenSubtitle => 'صدای خیشومی [ن] در پایان کلمه اضافه می‌کند.';

  @override
  String get fathatanLabel => 'فتحه‌تین (ـً)';

  @override
  String get fathatanSound => 'صدای [اَن]';

  @override
  String get kasratanLabel => 'کسره‌تین (ـٍ)';

  @override
  String get kasratanSound => 'صدای [اِن]';

  @override
  String get dammatanLabel => 'ضمه‌تین (ـٌ)';

  @override
  String get dammatanSound => 'صدای [اُن]';

  @override
  String get shaddaTitle => 'تشدید (ـّ — حرف دوگانه)';

  @override
  String get shaddaSubtitle => 'تأکید بر حرف را دو برابر می‌کند.';

  @override
  String get shaddaFathaLabel => 'تشدید + فتحه';

  @override
  String get shaddaFathaSound => 'تشدید + [اَ]';

  @override
  String get shaddaKasraLabel => 'تشدید + کسره';

  @override
  String get shaddaKasraSound => 'تشدید + [اِ]';

  @override
  String get shaddaDammaLabel => 'تشدید + ضمه';

  @override
  String get shaddaDammaSound => 'تشدید + [اُ]';

  @override
  String get progressiveWordsTitle => 'کلمات تدریجی (هجاها ← کلمه متصل)';

  @override
  String get allFilter => 'همه';

  @override
  String levelLabel(int level) {
    return 'سطح $level';
  }

  @override
  String get listenWord => 'شنیدن کلمه';

  @override
  String get step1TapSyllables => 'گام ۱ — روی هر هجا بزنید:';

  @override
  String get step2AssembleWord => 'گام ۲ — کلمه را بسازید';

  @override
  String get freeAssemblerTitle => 'کارگاه ترکیب آزاد';

  @override
  String get freeAssemblerSubtitle =>
      'یک حرکت انتخاب کنید سپس حروف را اضافه کنید تا کلمه ساخته شود.';

  @override
  String get speakTooltip => 'پخش صدا';

  @override
  String get clearTooltip => 'پاک کردن';

  @override
  String get tapLettersBelowHint => 'روی حروف زیر بزنید';

  @override
  String get navHome => 'خانه';

  @override
  String get navSurahs => 'سوره‌ها';

  @override
  String get navFavorites => 'علاقه‌مندی‌ها';

  @override
  String get navHadiths => 'احادیث';

  @override
  String get navMore => 'بیشتر';

  @override
  String get welcomeTagline => 'قرآن · تلاوت‌ها · احادیث';

  @override
  String get welcomeSubtitle => 'بشنو. بیندیش. بهتر زندگی کن.';

  @override
  String get welcomeReminderLabel => 'یادآوری روز';

  @override
  String get welcomeQuote => '«و بی‌تردید قرآن را برای پند گرفتن آسان ساختیم.»';

  @override
  String get welcomeQuoteSource => 'سوره قمر · ۵۴:۱۷';

  @override
  String get welcomeStartListening => 'شروع شنیدن';

  @override
  String get homeResumeTitle => 'ادامه شنیدن';

  @override
  String get homeNextTitle => 'پخش بعدی';

  @override
  String get homeGreeting => 'السلام علیکم';

  @override
  String get changeLanguageTooltip => 'تغییر زبان';

  @override
  String get homeSearchHint => 'جستجوی سوره یا شماره...';

  @override
  String get statusNowPlaying => 'در حال پخش';

  @override
  String get statusDiscover => 'کشف کنید';

  @override
  String surahNumberLabel(String number) {
    return 'سوره $number';
  }

  @override
  String get openPlayer => 'باز کردن پخش‌کننده';

  @override
  String get listen => 'شنیدن';

  @override
  String get memorizeTitle => 'حفظ';

  @override
  String get memorizeSubtitleShort => 'حفظ، مخفی‌سازی و آزمون';

  @override
  String get tafsirTitleShort => 'تفسیر';

  @override
  String get tafsirSubtitleShort => 'فرانسوی، عربی و انگلیسی';

  @override
  String get recitersTitle => 'قاریان';

  @override
  String voicesAvailableCount(int count) {
    return '$count صدا موجود است';
  }

  @override
  String get offlineTitle => 'آفلاین';

  @override
  String get savedSurahsSubtitle => 'سوره‌های ذخیره‌شده';

  @override
  String get learnArabicAlphabetTitle => 'یادگیری الفبای عربی';

  @override
  String get learnArabicAlphabetSubtitle => '۲۸ حرف، ۴ شکل، حرکات و اتصال';

  @override
  String get verseOfDayLabel => 'آیه روز';

  @override
  String get verseOfDayQuote =>
      '«آگاه باشید که تنها با یاد خدا دل‌ها آرامش می‌یابد.»';

  @override
  String get verseOfDaySource => 'سوره رعد · ۱۳:۲۸';

  @override
  String get seeAll => 'مشاهده همه';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeDark => 'تیره';

  @override
  String get themeSystem => 'سیستم';

  @override
  String get moreAppSubtitle => 'قرآن صوتی و احادیث';

  @override
  String get moreSectionLibrary => 'کتابخانه و تنظیمات';

  @override
  String get moreMemorizationTitle => 'حفظ و مرور';

  @override
  String get moreMemorizationSubtitle => 'تکرار بافاصله، مخفی‌سازی و آزمون';

  @override
  String get moreTafsirTitle => 'تفسیر سوره‌ها و آیات';

  @override
  String get moreTafsirSubtitle => 'فرانسوی (المختصر)، عربی و انگلیسی';

  @override
  String get moreLearnArabicTitle => 'یادگیری خواندن عربی';

  @override
  String get chooseVoice => 'انتخاب قاری';

  @override
  String get moreOfflineDownloadsTitle => 'دانلودهای آفلاین';

  @override
  String get moreOfflineDownloadsSubtitle => 'مدیریت سوره‌های ذخیره‌شده';

  @override
  String get appearanceTitle => 'ظاهر';

  @override
  String get languageTitle => 'زبان';

  @override
  String get notificationsTitle => 'اعلان‌ها';

  @override
  String get notificationsSubtitle => 'مدیریت هشدارها';

  @override
  String get aboutSectionTitle => 'درباره';

  @override
  String get aboutRatilni => 'درباره رتلنی';

  @override
  String get privacyPolicy => 'سیاست حفظ حریم خصوصی';

  @override
  String get rateApp => 'امتیاز به برنامه';

  @override
  String get chooseLanguageTitle => 'انتخاب زبان';

  @override
  String get makkiTab => 'مکی';

  @override
  String get madaniTab => 'مدنی';

  @override
  String get searchSurahHint => 'نام یا شماره سوره';

  @override
  String get noSurahFound => 'سوره‌ای یافت نشد';

  @override
  String get tryAnotherSearch => 'نام یا شماره دیگری را امتحان کنید.';

  @override
  String get myFavoritesTitle => 'علاقه‌مندی‌های من';

  @override
  String surahsCountTab(int count) {
    return 'سوره‌ها ($count)';
  }

  @override
  String recitersCountTab(int count) {
    return 'قاریان ($count)';
  }

  @override
  String get noFavoriteSurahTitle => 'سوره مورد علاقه‌ای نیست';

  @override
  String get noFavoriteSurahSubtitle =>
      'برای دیدن سوره‌های محبوب خود در اینجا، روی قلب در پخش‌کننده بزنید.';

  @override
  String savedSurahsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سوره ذخیره‌شده',
      one: '۱ سوره ذخیره‌شده',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteReciterTitle => 'قاری مورد علاقه‌ای نیست';

  @override
  String get noFavoriteReciterSubtitle =>
      'برای دسترسی سریع، روی قلب یک قاری بزنید.';

  @override
  String reciterSelectedSnack(String name) {
    return '$name انتخاب شد';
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
  String get deleteDownloadTitle => 'حذف دانلود؟';

  @override
  String deleteDownloadMessage(String surah, String reciter) {
    return '$surah ($reciter) دیگر به صورت آفلاین در دسترس نخواهد بود.';
  }

  @override
  String get cancel => 'لغو';

  @override
  String get delete => 'حذف';

  @override
  String downloadDeletedSnack(String surah) {
    return '$surah حذف شد.';
  }

  @override
  String get noDownloadsTitle => 'سوره دانلودشده‌ای نیست';

  @override
  String get noDownloadsSubtitle =>
      'برای شنیدن آفلاین، سوره‌ها را از پخش‌کننده دانلود کنید.';

  @override
  String get searchReciterHint => 'جستجوی قاری';

  @override
  String get surahFilterLabel => 'سوره';

  @override
  String get rewayaFilterLabel => 'روایت';

  @override
  String get noReciterFound => 'قاری یافت نشد';

  @override
  String get clearFilters => 'پاک کردن فیلترها';

  @override
  String get chooseSurahTitle => 'انتخاب سوره';

  @override
  String get chooseRewayaTitle => 'انتخاب روایت';

  @override
  String get noFilterItemsAvailable => 'موردی برای این فیلتر موجود نیست.';

  @override
  String get alreadyDownloadedSnack => 'قبلاً دانلود شده است!';

  @override
  String get downloadCompleteSnack => 'دانلود کامل شد!';

  @override
  String get downloadErrorSnack => 'خطا در دانلود';

  @override
  String get nowPlayingLabel => 'در حال پخش';

  @override
  String get selectSurahPlaceholder => 'یک سوره انتخاب کنید';

  @override
  String get textModeLabel => 'متن';

  @override
  String get coverModeLabel => 'جلد';

  @override
  String get noSurahPlaceholder => 'بدون سوره';

  @override
  String get selectReciterPlaceholder => 'یک قاری انتخاب کنید';

  @override
  String speedLabel(String speed) {
    return 'سرعت ${speed}x';
  }

  @override
  String get timerLabel => 'زمان‌سنج';

  @override
  String get timerFeatureName => 'زمان‌سنج';

  @override
  String get translationLabel => 'ترجمه';

  @override
  String comingSoonMessage(String feature) {
    return '$feature به‌زودی در دسترس خواهد بود.';
  }

  @override
  String get downloadLabel => 'دانلود';

  @override
  String get downloadedLabel => 'دانلود شد';

  @override
  String get textAndTranslationTitle => 'متن و ترجمه';

  @override
  String get textsUnavailable => 'متن در دسترس نیست';

  @override
  String verseNumberLabel(int num) {
    return 'آیه $num';
  }

  @override
  String get tafsirAlMukhtasarHeader => 'تفسیر · المختصر';

  @override
  String get arabicLangLabel => 'عربی';

  @override
  String get phoneticLangLabel => 'آوانگاری';

  @override
  String get frenchLangLabel => 'فرانسوی';

  @override
  String verseOfTotal(int current, int total) {
    return 'آیه $current از $total';
  }

  @override
  String get letterDetailPositionsTitle => '۴ جایگاه در کلمه';

  @override
  String get shortVowelsShortTitle => 'حرکات کوتاه';

  @override
  String get longVowelsShortTitle => 'حروف مد';

  @override
  String get shaddaShortTitle => 'تشدید (حرف دوگانه)';

  @override
  String letterIndexOfTotal(int id, int total) {
    return 'حرف $id / $total';
  }

  @override
  String phoneticSoundLabel(String phonetic) {
    return 'صدا: [$phonetic]';
  }

  @override
  String get nonConnectorLetterNote =>
      'حرف ناپیوسته: هرگز به حرف بعدی متصل نمی‌شود.';

  @override
  String get posIsolatedLabel => 'جدا';

  @override
  String get posIsolatedHint => 'تنها';

  @override
  String get posInitialLabel => 'آغازین';

  @override
  String get posInitialHint => 'شروع';

  @override
  String get posMedialLabel => 'میانی';

  @override
  String get posMedialHint => 'وسط';

  @override
  String get posFinalLabel => 'پایانی';

  @override
  String get posFinalHint => 'پایان';

  @override
  String get previousLabel => 'قبلی';

  @override
  String get nextLabel => 'بعدی';

  @override
  String get hadithsLoadError => 'خطا در بارگذاری احادیث.';

  @override
  String get hadithsSearchError => 'نتیجه‌ای یافت نشد یا خطای اتصال.';

  @override
  String get searchHadithHint => 'جستجوی موضوع (مثلاً: روزه...)';

  @override
  String get noHadithFound => 'حدیثی یافت نشد.';

  @override
  String get copyHadithTooltip => 'کپی حدیث';

  @override
  String get hadithCopiedSnack => 'حدیث کپی شد';

  @override
  String get explanationLabel => 'توضیح';

  @override
  String get tafsirLoadError => 'بارگذاری تفسیر برای این سوره ممکن نشد.';

  @override
  String get tafsirEditionLoadError => 'بارگذاری این نسخه تفسیر ممکن نشد.';

  @override
  String get englishLangLabel => 'انگلیسی';

  @override
  String get searchSurahEllipsis => 'جستجوی سوره...';

  @override
  String get verseSearchHint => 'شماره آیه یا کلیدواژه...';

  @override
  String get retryLabel => 'تلاش مجدد';

  @override
  String get noMatchingVerse => 'آیه منطبقی یافت نشد.';

  @override
  String get tafsirUnavailableForVerse => 'تفسیر برای این آیه موجود نیست.';

  @override
  String get copyTooltip => 'کپی';

  @override
  String get verseAndTafsirCopiedSnack => 'آیه و تفسیر کپی شدند';

  @override
  String get tafsirCapsHeader => 'تفسیر';

  @override
  String get hifzTabMemorize => 'حفظ';

  @override
  String get hifzTabQuiz => 'آزمون';

  @override
  String get hifzTabReviews => 'مرور';

  @override
  String get versesLoadError =>
      'بارگذاری آیات ممکن نشد. اتصال خود را بررسی کنید.';

  @override
  String get hifzScreenTitle => 'حفظ';

  @override
  String get verseAudioError => 'پخش صوت آیه ممکن نشد.';

  @override
  String memorizedProgressCount(int mem, int total) {
    return '$mem / $total آیه حفظ شده';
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
  String get maskVisible => 'نمایش';

  @override
  String get maskHints => 'راهنما';

  @override
  String get maskHidden => 'مخفی';

  @override
  String get simpleArabicLabel => 'ساده';

  @override
  String get translationLangTooltip => 'زبان ترجمه';

  @override
  String get hideTranslation => 'مخفی کردن ترجمه';

  @override
  String get showTranslation => 'نمایش ترجمه';

  @override
  String verseIndexOfTotal(int current, int total) {
    return 'آیه $current / $total';
  }

  @override
  String get sajdahObligatory => 'سجده واجب';

  @override
  String get sajdahRecommended => 'سجده مستحب';

  @override
  String get hideTafsir => 'مخفی کردن تفسیر';

  @override
  String showTafsirCount(int count) {
    return 'مشاهده تفسیر ($count)';
  }

  @override
  String get pauseLabel => 'توقف';

  @override
  String repeatProgress(int count, int target) {
    return 'تکرار $count/$target';
  }

  @override
  String get scheduledReview12h => 'برای مرور زمان‌بندی شد (۱۲ ساعت)';

  @override
  String get needsReviewLabel => 'نیاز به مرور';

  @override
  String get reviewedLabel => 'مرور شد';

  @override
  String get memorizedLabel => 'حفظ شد';

  @override
  String get quizMinVersesMsg =>
      'برای شروع آزمون، سوره‌ای با حداقل ۴ آیه انتخاب کنید.';

  @override
  String quizScoreLabel(int score, int total) {
    return 'امتیاز: $score / $total';
  }

  @override
  String get anotherQuestionLabel => 'سوال دیگر';

  @override
  String get quizPromptNextVerse => 'آیه بعدی کدام است؟';

  @override
  String get quizPromptTranslation => 'کدام ترجمه مطابقت دارد؟';

  @override
  String get nextQuestionLabel => 'سوال بعدی';

  @override
  String get randomVerseTitle => 'آیه تصادفی (Jaloot)';

  @override
  String get drawVerseLabel => 'انتخاب آیه';

  @override
  String get memorizedVersesStat => 'آیات حفظ‌شده';

  @override
  String get toReviewTodayStat => 'برای مرور امروز';

  @override
  String get reviewsEmptyHint =>
      'برای فعال‌سازی تکرار بافاصله، آیات را در تب حفظ به عنوان «حفظ شد» علامت بزنید.';

  @override
  String get toReviewNowHeader => 'هم‌اکنون مرور کنید';

  @override
  String get memorizedVersesHeader => 'آیات حفظ‌شده';

  @override
  String surahVerseLabel(String surah, int verse) {
    return '$surah · آیه $verse';
  }

  @override
  String get reviewDueLabel => 'زمان مرور رسیده';

  @override
  String srsLevelLabel(int level) {
    return 'سطح SRS $level';
  }
}
