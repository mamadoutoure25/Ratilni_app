// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get letters => '٢٨ حرفاً، الحركات والوصل';

  @override
  String get slow => 'بطيء';

  @override
  String get normal => 'عادي';

  @override
  String get alphabet => 'الحروف';

  @override
  String get vowels => 'الحركات';

  @override
  String get assembly => 'الوصل';

  @override
  String get allLetters => 'جميع الحروف (28)';

  @override
  String get nonConnectors => 'غير متصلة (6)';

  @override
  String get nonConnectingLettersRule =>
      'هذه الحروف الستة (ا، د، ذ، ر، ز، و) لا تتصل أبداً بالحرف الذي يليها.';

  @override
  String get tapLetterHint =>
      'اضغط على حرف لرؤية أشكاله الأربعة، وحركاته، والاستماع إليه.';

  @override
  String get chooseLetterVowelsPrompt => 'اختر حرفاً لتجربة جميع حركاته:';

  @override
  String get learnToRead => 'تعلم القراءة';

  @override
  String get shortVowelsTitle => 'الحركات القصيرة (التشكيل)';

  @override
  String get shortVowelsSubtitle => 'علامات تُوضع فوق الحرف أو تحته.';

  @override
  String get fathaLabel => 'فتحة (ـَ)';

  @override
  String get fathaSound => 'صوت [أَ] قصير';

  @override
  String get kasraLabel => 'كسرة (ـِ)';

  @override
  String get kasraSound => 'صوت [إِ] قصير';

  @override
  String get dammaLabel => 'ضمة (ـُ)';

  @override
  String get dammaSound => 'صوت [أُ] قصير';

  @override
  String get sukunLabel => 'سكون (ـْ)';

  @override
  String get sukunSound => 'حرف ساكن';

  @override
  String get longVowelsTitle => 'حروف المد (المستوى 2)';

  @override
  String get longVowelsSubtitle => 'إطالة الصوت بـ ا أو ي أو و.';

  @override
  String get maddAlifLabel => 'مد بالألف';

  @override
  String get maddAlifSound => 'صوت [آ] طويل';

  @override
  String get maddYaLabel => 'مد بالياء';

  @override
  String get maddYaSound => 'صوت [ي] طويل';

  @override
  String get maddWawLabel => 'مد بالواو';

  @override
  String get maddWawSound => 'صوت [و] طويل';

  @override
  String get tanweenTitle => 'التنوين (حركة مزدوجة في آخر الكلمة)';

  @override
  String get tanweenSubtitle => 'يضيف صوت نون ساكنة [ن] في نهاية الكلمة.';

  @override
  String get fathatanLabel => 'تنوين فتح (ـً)';

  @override
  String get fathatanSound => 'صوت [ـًا]';

  @override
  String get kasratanLabel => 'تنوين كسر (ـٍ)';

  @override
  String get kasratanSound => 'صوت [ـٍ]';

  @override
  String get dammatanLabel => 'تنوين ضم (ـٌ)';

  @override
  String get dammatanSound => 'صوت [ـٌ]';

  @override
  String get shaddaTitle => 'الشدة (ـّ — حرف مضعّف)';

  @override
  String get shaddaSubtitle => 'تضاعف النطق بالحرف.';

  @override
  String get shaddaFathaLabel => 'شدة + فتحة';

  @override
  String get shaddaFathaSound => 'تشديد + [أَ]';

  @override
  String get shaddaKasraLabel => 'شدة + كسرة';

  @override
  String get shaddaKasraSound => 'تشديد + [إِ]';

  @override
  String get shaddaDammaLabel => 'شدة + ضمة';

  @override
  String get shaddaDammaSound => 'تشديد + [أُ]';

  @override
  String get progressiveWordsTitle => 'كلمات متدرجة (مقاطع ← كلمة متصلة)';

  @override
  String get allFilter => 'الكل';

  @override
  String levelLabel(int level) {
    return 'المستوى $level';
  }

  @override
  String get listenWord => 'استمع للكلمة';

  @override
  String get step1TapSyllables => 'الخطوة 1 — اضغط على كل مقطع:';

  @override
  String get step2AssembleWord => 'الخطوة 2 — اجمع الكلمة';

  @override
  String get freeAssemblerTitle => 'ورشة التركيب الحر';

  @override
  String get freeAssemblerSubtitle =>
      'اختر حركة ثم أضف حروفاً لترى الكلمة تتشكل.';

  @override
  String get speakTooltip => 'استماع';

  @override
  String get clearTooltip => 'مسح';

  @override
  String get tapLettersBelowHint => 'اضغط على الحروف أدناه';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navSurahs => 'السور';

  @override
  String get navFavorites => 'المفضلة';

  @override
  String get navHadiths => 'الأحاديث';

  @override
  String get navMore => 'المزيد';

  @override
  String get welcomeTagline => 'القرآن · التلاوات · الأحاديث';

  @override
  String get welcomeSubtitle => 'استمع. تدبّر. عِش أفضل.';

  @override
  String get welcomeReminderLabel => 'تذكير اليوم';

  @override
  String get welcomeQuote => '« ولقد يسّرنا القرآن للذكر فهل من مدّكر »';

  @override
  String get welcomeQuoteSource => 'سورة القمر · 54:17';

  @override
  String get welcomeStartListening => 'ابدأ الاستماع';

  @override
  String get homeResumeTitle => 'للمتابعة';

  @override
  String get homeNextTitle => 'للاستماع تالياً';

  @override
  String get homeGreeting => 'السلام عليكم';

  @override
  String get changeLanguageTooltip => 'تغيير اللغة';

  @override
  String get homeSearchHint => 'ابحث عن سورة أو رقم...';

  @override
  String get statusNowPlaying => 'قيد التشغيل';

  @override
  String get statusDiscover => 'اكتشف';

  @override
  String surahNumberLabel(String number) {
    return 'سورة $number';
  }

  @override
  String get openPlayer => 'فتح المشغّل';

  @override
  String get listen => 'استماع';

  @override
  String get memorizeTitle => 'الحفظ';

  @override
  String get memorizeSubtitleShort => 'حفظ، إخفاء واختبار';

  @override
  String get tafsirTitleShort => 'التفسير';

  @override
  String get tafsirSubtitleShort => 'الفرنسية، العربية والإنجليزية';

  @override
  String get recitersTitle => 'القراء';

  @override
  String voicesAvailableCount(int count) {
    return '$count صوتاً متاحاً';
  }

  @override
  String get offlineTitle => 'بدون إنترنت';

  @override
  String get savedSurahsSubtitle => 'السور المحفوظة';

  @override
  String get learnArabicAlphabetTitle => 'تعلم الأبجدية العربية';

  @override
  String get learnArabicAlphabetSubtitle => '28 حرفاً، 4 أشكال، الحركات والوصل';

  @override
  String get verseOfDayLabel => 'آية اليوم';

  @override
  String get verseOfDayQuote => '« ألا بذكر الله تطمئن القلوب »';

  @override
  String get verseOfDaySource => 'سورة الرعد · 13:28';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeSystem => 'النظام';

  @override
  String get moreAppSubtitle => 'القرآن الصوتي والأحاديث';

  @override
  String get moreSectionLibrary => 'المكتبة والتفضيلات';

  @override
  String get moreMemorizationTitle => 'الحفظ والمراجعة';

  @override
  String get moreMemorizationSubtitle => 'التكرار المتباعد، الإخفاء والاختبار';

  @override
  String get moreTafsirTitle => 'تفسير السور والآيات';

  @override
  String get moreTafsirSubtitle => 'الفرنسية (المختصر)، العربية والإنجليزية';

  @override
  String get moreLearnArabicTitle => 'تعلم قراءة العربية';

  @override
  String get chooseVoice => 'اختر قارئاً';

  @override
  String get moreOfflineDownloadsTitle => 'التنزيلات بدون إنترنت';

  @override
  String get moreOfflineDownloadsSubtitle => 'إدارة السور المحفوظة';

  @override
  String get appearanceTitle => 'المظهر';

  @override
  String get languageTitle => 'اللغة';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get notificationsSubtitle => 'إدارة التنبيهات';

  @override
  String get aboutSectionTitle => 'حول';

  @override
  String get aboutRatilni => 'حول رتلني';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get rateApp => 'تقييم التطبيق';

  @override
  String get chooseLanguageTitle => 'اختر اللغة';

  @override
  String get makkiTab => 'مكية';

  @override
  String get madaniTab => 'مدنية';

  @override
  String get searchSurahHint => 'اسم السورة أو رقمها';

  @override
  String get noSurahFound => 'لم يتم العثور على سورة';

  @override
  String get tryAnotherSearch => 'جرب اسماً أو رقماً آخر.';

  @override
  String get myFavoritesTitle => 'مفضلتي';

  @override
  String surahsCountTab(int count) {
    return 'السور ($count)';
  }

  @override
  String recitersCountTab(int count) {
    return 'القراء ($count)';
  }

  @override
  String get noFavoriteSurahTitle => 'لا توجد سورة مفضلة';

  @override
  String get noFavoriteSurahSubtitle =>
      'اضغط على القلب في المشغّل للعثور على سورك المفضلة هنا.';

  @override
  String savedSurahsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سور محفوظة',
      one: 'سورة واحدة محفوظة',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteReciterTitle => 'لا يوجد قارئ مفضل';

  @override
  String get noFavoriteReciterSubtitle =>
      'اضغط على قلب القارئ للوصول إليه سريعاً هنا.';

  @override
  String reciterSelectedSnack(String name) {
    return 'تم اختيار $name';
  }

  @override
  String get makkiLabel => 'مكية';

  @override
  String get madaniLabel => 'مدنية';

  @override
  String pageShort(int page) {
    return 'ص.$page';
  }

  @override
  String get deleteDownloadTitle => 'حذف التنزيل؟';

  @override
  String deleteDownloadMessage(String surah, String reciter) {
    return 'لن تتوفر $surah ($reciter) بدون إنترنت بعد الآن.';
  }

  @override
  String get cancel => 'إلغاء';

  @override
  String get delete => 'حذف';

  @override
  String downloadDeletedSnack(String surah) {
    return 'تم حذف $surah.';
  }

  @override
  String get noDownloadsTitle => 'لا توجد سورة محمّلة';

  @override
  String get noDownloadsSubtitle =>
      'قم بتنزيل السور من المشغّل للاستماع إليها بدون إنترنت.';

  @override
  String get searchReciterHint => 'ابحث عن قارئ';

  @override
  String get surahFilterLabel => 'سورة';

  @override
  String get rewayaFilterLabel => 'الرواية';

  @override
  String get noReciterFound => 'لم يتم العثور على قارئ';

  @override
  String get clearFilters => 'مسح الفلاتر';

  @override
  String get chooseSurahTitle => 'اختر سورة';

  @override
  String get chooseRewayaTitle => 'اختر رواية';

  @override
  String get noFilterItemsAvailable => 'لا توجد عناصر متاحة لهذا الفلتر.';

  @override
  String get alreadyDownloadedSnack => 'تم التنزيل مسبقاً!';

  @override
  String get downloadCompleteSnack => 'اكتمل التنزيل!';

  @override
  String get downloadErrorSnack => 'خطأ في التنزيل';

  @override
  String get nowPlayingLabel => 'قيد التشغيل';

  @override
  String get selectSurahPlaceholder => 'اختر سورة';

  @override
  String get textModeLabel => 'النص';

  @override
  String get coverModeLabel => 'الغلاف';

  @override
  String get noSurahPlaceholder => 'لا توجد سورة';

  @override
  String get selectReciterPlaceholder => 'اختر قارئاً';

  @override
  String speedLabel(String speed) {
    return 'السرعة ${speed}x';
  }

  @override
  String get timerLabel => 'المؤقت';

  @override
  String get timerFeatureName => 'المؤقت';

  @override
  String get translationLabel => 'الترجمة';

  @override
  String comingSoonMessage(String feature) {
    return 'ستتوفر ميزة $feature قريباً.';
  }

  @override
  String get downloadLabel => 'تنزيل';

  @override
  String get downloadedLabel => 'تم التنزيل';

  @override
  String get textAndTranslationTitle => 'النص والترجمة';

  @override
  String get textsUnavailable => 'النصوص غير متوفرة';

  @override
  String verseNumberLabel(int num) {
    return 'الآية $num';
  }

  @override
  String get tafsirAlMukhtasarHeader => 'التفسير · المختصر';

  @override
  String get arabicLangLabel => 'العربية';

  @override
  String get phoneticLangLabel => 'النطق الصوتي';

  @override
  String get frenchLangLabel => 'الفرنسية';

  @override
  String verseOfTotal(int current, int total) {
    return 'الآية $current من $total';
  }

  @override
  String get letterDetailPositionsTitle => 'المواضع الأربعة في الكلمة';

  @override
  String get shortVowelsShortTitle => 'الحركات القصيرة';

  @override
  String get longVowelsShortTitle => 'حروف المد';

  @override
  String get shaddaShortTitle => 'الشدة (حرف مضعّف)';

  @override
  String letterIndexOfTotal(int id, int total) {
    return 'الحرف $id / $total';
  }

  @override
  String phoneticSoundLabel(String phonetic) {
    return 'الصوت: [$phonetic]';
  }

  @override
  String get nonConnectorLetterNote =>
      'حرف غير متصل: لا يتصل أبداً بالحرف الذي يليه.';

  @override
  String get posIsolatedLabel => 'منفصل';

  @override
  String get posIsolatedHint => 'مفرد';

  @override
  String get posInitialLabel => 'أول الكلمة';

  @override
  String get posInitialHint => 'بداية';

  @override
  String get posMedialLabel => 'وسط الكلمة';

  @override
  String get posMedialHint => 'وسط';

  @override
  String get posFinalLabel => 'آخر الكلمة';

  @override
  String get posFinalHint => 'نهاية';

  @override
  String get previousLabel => 'السابق';

  @override
  String get nextLabel => 'التالي';

  @override
  String get hadithsLoadError => 'خطأ في تحميل الأحاديث.';

  @override
  String get hadithsSearchError => 'لا توجد نتائج أو خطأ في الاتصال.';

  @override
  String get searchHadithHint => 'ابحث عن موضوع (مثلاً: الصيام...)';

  @override
  String get noHadithFound => 'لم يتم العثور على حديث.';

  @override
  String get copyHadithTooltip => 'نسخ الحديث';

  @override
  String get hadithCopiedSnack => 'تم نسخ الحديث';

  @override
  String get explanationLabel => 'الشرح';

  @override
  String get tafsirLoadError => 'تعذر تحميل التفسير لهذه السورة.';

  @override
  String get tafsirEditionLoadError => 'تعذر تحميل هذه النسخة من التفسير.';

  @override
  String get englishLangLabel => 'الإنجليزية';

  @override
  String get searchSurahEllipsis => 'ابحث عن سورة...';

  @override
  String get verseSearchHint => 'رقم الآية أو كلمة مفتاحية...';

  @override
  String get retryLabel => 'إعادة المحاولة';

  @override
  String get noMatchingVerse => 'لا توجد آية مطابقة.';

  @override
  String get tafsirUnavailableForVerse => 'التفسير غير متوفر لهذه الآية.';

  @override
  String get copyTooltip => 'نسخ';

  @override
  String get verseAndTafsirCopiedSnack => 'تم نسخ الآية والتفسير';

  @override
  String get tafsirCapsHeader => 'التفسير';

  @override
  String get hifzTabMemorize => 'حفظ';

  @override
  String get hifzTabQuiz => 'اختبار';

  @override
  String get hifzTabReviews => 'مراجعة';

  @override
  String get versesLoadError => 'تعذر تحميل الآيات. تحقق من اتصالك.';

  @override
  String get hifzScreenTitle => 'الحفظ';

  @override
  String get verseAudioError => 'تعذر تشغيل صوت الآية.';

  @override
  String memorizedProgressCount(int mem, int total) {
    return '$mem / $total آية محفوظة';
  }

  @override
  String pagesRangeLabel(String start, String end) {
    return 'الصفحات $start–$end';
  }

  @override
  String revelationOrderLabel(String order) {
    return 'النزول $order';
  }

  @override
  String get maskVisible => 'ظاهر';

  @override
  String get maskHints => 'تلميحات';

  @override
  String get maskHidden => 'مخفي';

  @override
  String get simpleArabicLabel => 'مبسّط';

  @override
  String get translationLangTooltip => 'لغة الترجمة';

  @override
  String get hideTranslation => 'إخفاء الترجمة';

  @override
  String get showTranslation => 'إظهار الترجمة';

  @override
  String verseIndexOfTotal(int current, int total) {
    return 'الآية $current / $total';
  }

  @override
  String get sajdahObligatory => 'سجدة واجبة';

  @override
  String get sajdahRecommended => 'سجدة مستحبة';

  @override
  String get hideTafsir => 'إخفاء التفسير';

  @override
  String showTafsirCount(int count) {
    return 'عرض التفسير ($count)';
  }

  @override
  String get pauseLabel => 'إيقاف مؤقت';

  @override
  String repeatProgress(int count, int target) {
    return 'تكرار $count/$target';
  }

  @override
  String get scheduledReview12h => 'مجدول للمراجعة (12 ساعة)';

  @override
  String get needsReviewLabel => 'للمراجعة';

  @override
  String get reviewedLabel => 'تمت المراجعة';

  @override
  String get memorizedLabel => 'محفوظ';

  @override
  String get quizMinVersesMsg =>
      'اختر سورة تحتوي على 4 آيات على الأقل لبدء الاختبار.';

  @override
  String quizScoreLabel(int score, int total) {
    return 'النتيجة: $score / $total';
  }

  @override
  String get anotherQuestionLabel => 'سؤال آخر';

  @override
  String get quizPromptNextVerse => 'ما هي الآية التالية؟';

  @override
  String get quizPromptTranslation => 'أي ترجمة تطابق الآية؟';

  @override
  String get nextQuestionLabel => 'السؤال التالي';

  @override
  String get randomVerseTitle => 'آية عشوائية';

  @override
  String get drawVerseLabel => 'اسحب آية';

  @override
  String get memorizedVersesStat => 'الآيات المحفوظة';

  @override
  String get toReviewTodayStat => 'للمراجعة اليوم';

  @override
  String get reviewsEmptyHint =>
      'حدد الآيات كـ «محفوظ» في تبويب الحفظ لتفعيل التكرار المتباعد.';

  @override
  String get toReviewNowHeader => 'للمراجعة الآن';

  @override
  String get memorizedVersesHeader => 'الآيات المحفوظة';

  @override
  String surahVerseLabel(String surah, int verse) {
    return '$surah · الآية $verse';
  }

  @override
  String get reviewDueLabel => 'حان وقت المراجعة';

  @override
  String srsLevelLabel(int level) {
    return 'مستوى التكرار $level';
  }
}
