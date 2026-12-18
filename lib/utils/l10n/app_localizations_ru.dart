// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get letters => '28 букв, огласовки и соединение';

  @override
  String get slow => 'Медленно';

  @override
  String get normal => 'Обычно';

  @override
  String get alphabet => 'Алфавит';

  @override
  String get vowels => 'Огласовки';

  @override
  String get assembly => 'Соединение';

  @override
  String get allLetters => 'Все (28)';

  @override
  String get nonConnectors => 'Несоединяемые (6)';

  @override
  String get nonConnectingLettersRule =>
      'Эти 6 букв (ا, د, ذ, ر, ز, و) никогда не соединяются со следующей буквой.';

  @override
  String get tapLetterHint =>
      'Нажмите на букву, чтобы увидеть 4 формы, огласовки и прослушать.';

  @override
  String get chooseLetterVowelsPrompt =>
      'Выберите букву, чтобы проверить все её огласовки:';

  @override
  String get learnToRead => 'Научиться читать';

  @override
  String get shortVowelsTitle => 'Краткие огласовки (Харакат / التشكيل)';

  @override
  String get shortVowelsSubtitle => 'Диакритические знаки над или под буквой.';

  @override
  String get fathaLabel => 'Фатха (ـَ)';

  @override
  String get fathaSound => 'Краткий звук [а]';

  @override
  String get kasraLabel => 'Кясра (ـِ)';

  @override
  String get kasraSound => 'Краткий звук [и]';

  @override
  String get dammaLabel => 'Дамма (ـُ)';

  @override
  String get dammaSound => 'Краткий звук [у]';

  @override
  String get sukunLabel => 'Сукун (ـْ)';

  @override
  String get sukunSound => 'Согласная без огласовки';

  @override
  String get longVowelsTitle => 'Долгие гласные (Мадд — Уровень 2)';

  @override
  String get longVowelsSubtitle => 'Удлинение звука с ا, ي или و.';

  @override
  String get maddAlifLabel => 'Мадд Алиф';

  @override
  String get maddAlifSound => 'Долгий звук [ā]';

  @override
  String get maddYaLabel => 'Мадд Йа';

  @override
  String get maddYaSound => 'Долгий звук [ī]';

  @override
  String get maddWawLabel => 'Мадд Вав';

  @override
  String get maddWawSound => 'Долгий звук [ū]';

  @override
  String get tanweenTitle => 'Танвин (двойная огласовка в конце)';

  @override
  String get tanweenSubtitle => 'Добавляет носовой звук [н] в конце слова.';

  @override
  String get fathatanLabel => 'Фатхатан (ـً)';

  @override
  String get fathatanSound => 'Звук [ан]';

  @override
  String get kasratanLabel => 'Кясратан (ـٍ)';

  @override
  String get kasratanSound => 'Звук [ин]';

  @override
  String get dammatanLabel => 'Дамматан (ـٌ)';

  @override
  String get dammatanSound => 'Звук [ун]';

  @override
  String get shaddaTitle => 'Шадда (ـّ — удвоенная согласная)';

  @override
  String get shaddaSubtitle => 'Удваивает произношение согласной.';

  @override
  String get shaddaFathaLabel => 'Шадда + Фатха';

  @override
  String get shaddaFathaSound => 'Удвоение + [а]';

  @override
  String get shaddaKasraLabel => 'Шадда + Кясра';

  @override
  String get shaddaKasraSound => 'Удвоение + [и]';

  @override
  String get shaddaDammaLabel => 'Шадда + Дамма';

  @override
  String get shaddaDammaSound => 'Удвоение + [у]';

  @override
  String get progressiveWordsTitle =>
      'Постепенные слова (Слоги → Слитное слово)';

  @override
  String get allFilter => 'Все';

  @override
  String levelLabel(int level) {
    return 'Уровень $level';
  }

  @override
  String get listenWord => 'Прослушать слово';

  @override
  String get step1TapSyllables => 'Шаг 1 — Нажмите на каждый слог:';

  @override
  String get step2AssembleWord => 'Шаг 2 — Соберите слово';

  @override
  String get freeAssemblerTitle => 'Мастерская свободного сложения';

  @override
  String get freeAssemblerSubtitle =>
      'Выберите огласовку, затем добавьте буквы, чтобы увидеть слово.';

  @override
  String get speakTooltip => 'Озвучить';

  @override
  String get clearTooltip => 'Очистить';

  @override
  String get tapLettersBelowHint => 'Нажмите на буквы ниже';

  @override
  String get navHome => 'Главная';

  @override
  String get navSurahs => 'Суры';

  @override
  String get navFavorites => 'Избранное';

  @override
  String get navHadiths => 'Хадисы';

  @override
  String get navMore => 'Ещё';

  @override
  String get welcomeTagline => 'КОРАН · ЧТЕНИЕ · ХАДИСЫ';

  @override
  String get welcomeSubtitle => 'Слушай. Размышляй. Живи лучше.';

  @override
  String get welcomeReminderLabel => 'НАПОМИНАНИЕ ДНЯ';

  @override
  String get welcomeQuote => '«Мы облегчили Коран для поминания.»';

  @override
  String get welcomeQuoteSource => 'Сура Аль-Камар · 54:17';

  @override
  String get welcomeStartListening => 'Начать прослушивание';

  @override
  String get homeResumeTitle => 'Продолжить';

  @override
  String get homeNextTitle => 'Послушать далее';

  @override
  String get homeGreeting => 'Ас-саляму алейкум';

  @override
  String get changeLanguageTooltip => 'Сменить язык';

  @override
  String get homeSearchHint => 'Поиск суры или номера...';

  @override
  String get statusNowPlaying => 'СЕЙЧАС ИГРАЕТ';

  @override
  String get statusDiscover => 'ОТКРЫТЬ';

  @override
  String surahNumberLabel(String number) {
    return 'Сура $number';
  }

  @override
  String get openPlayer => 'Открыть плеер';

  @override
  String get listen => 'Слушать';

  @override
  String get memorizeTitle => 'Заучивание';

  @override
  String get memorizeSubtitleShort => 'Хифз, скрытие и тест';

  @override
  String get tafsirTitleShort => 'Тафсир';

  @override
  String get tafsirSubtitleShort => 'FR, Арабский и Английский';

  @override
  String get recitersTitle => 'Чтецы';

  @override
  String voicesAvailableCount(int count) {
    return 'Доступно голосов: $count';
  }

  @override
  String get offlineTitle => 'Офлайн';

  @override
  String get savedSurahsSubtitle => 'Сохранённые суры';

  @override
  String get learnArabicAlphabetTitle => 'Изучить арабский алфавит';

  @override
  String get learnArabicAlphabetSubtitle =>
      '28 букв, 4 позиции, огласовки и соединение';

  @override
  String get verseOfDayLabel => 'АЯТ ДНЯ';

  @override
  String get verseOfDayQuote =>
      '«Поистине, поминанием Аллаха утешаются сердца.»';

  @override
  String get verseOfDaySource => 'Сура Ар-Рад · 13:28';

  @override
  String get seeAll => 'Все';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get themeSystem => 'Системная';

  @override
  String get moreAppSubtitle => 'Аудио Коран и Хадисы';

  @override
  String get moreSectionLibrary => 'Библиотека и настройки';

  @override
  String get moreMemorizationTitle => 'Заучивание и Хифз';

  @override
  String get moreMemorizationSubtitle =>
      'Интервальное повторение, скрытие и тест';

  @override
  String get moreTafsirTitle => 'Тафсир сур и аятов';

  @override
  String get moreTafsirSubtitle =>
      'Французский (Аль-Мухтасар), Арабский и Английский';

  @override
  String get moreLearnArabicTitle => 'Научиться читать по-арабски';

  @override
  String get chooseVoice => 'Выбрать голос';

  @override
  String get moreOfflineDownloadsTitle => 'Офлайн-загрузки';

  @override
  String get moreOfflineDownloadsSubtitle => 'Управление сохранёнными сурами';

  @override
  String get appearanceTitle => 'Оформление';

  @override
  String get languageTitle => 'Язык';

  @override
  String get notificationsTitle => 'Уведомления';

  @override
  String get notificationsSubtitle => 'Управление оповещениями';

  @override
  String get aboutSectionTitle => 'О приложении';

  @override
  String get aboutRatilni => 'О Ratilni';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get rateApp => 'Оценить приложение';

  @override
  String get chooseLanguageTitle => 'Выберите язык';

  @override
  String get makkiTab => 'Мекканские';

  @override
  String get madaniTab => 'Мединские';

  @override
  String get searchSurahHint => 'Название или номер суры';

  @override
  String get noSurahFound => 'Сура не найдена';

  @override
  String get tryAnotherSearch => 'Попробуйте другое название или номер.';

  @override
  String get myFavoritesTitle => 'Моё избранное';

  @override
  String surahsCountTab(int count) {
    return 'Суры ($count)';
  }

  @override
  String recitersCountTab(int count) {
    return 'Чтецы ($count)';
  }

  @override
  String get noFavoriteSurahTitle => 'Нет избранных сур';

  @override
  String get noFavoriteSurahSubtitle =>
      'Нажмите на сердечко в плеере, чтобы добавить суры в избранное.';

  @override
  String savedSurahsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сохранённых сур: $count',
      one: '1 сохранённая сура',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteReciterTitle => 'Нет избранных чтецов';

  @override
  String get noFavoriteReciterSubtitle =>
      'Нажмите на сердечко чтеца, чтобы быстро находить его здесь.';

  @override
  String reciterSelectedSnack(String name) {
    return 'Выбран чтец: $name';
  }

  @override
  String get makkiLabel => 'Мекканская';

  @override
  String get madaniLabel => 'Мединская';

  @override
  String pageShort(int page) {
    return 'с.$page';
  }

  @override
  String get deleteDownloadTitle => 'Удалить загрузку?';

  @override
  String deleteDownloadMessage(String surah, String reciter) {
    return '$surah ($reciter) больше не будет доступна офлайн.';
  }

  @override
  String get cancel => 'Отмена';

  @override
  String get delete => 'Удалить';

  @override
  String downloadDeletedSnack(String surah) {
    return '$surah удалена.';
  }

  @override
  String get noDownloadsTitle => 'Нет загруженных сур';

  @override
  String get noDownloadsSubtitle =>
      'Загружайте суры из плеера для прослушивания без интернета.';

  @override
  String get searchReciterHint => 'Поиск чтеца';

  @override
  String get surahFilterLabel => 'Сура';

  @override
  String get rewayaFilterLabel => 'Чтение';

  @override
  String get noReciterFound => 'Чтец не найден';

  @override
  String get clearFilters => 'Сбросить фильтры';

  @override
  String get chooseSurahTitle => 'Выберите суру';

  @override
  String get chooseRewayaTitle => 'Выберите риваят';

  @override
  String get noFilterItemsAvailable => 'Нет элементов для этого фильтра.';

  @override
  String get alreadyDownloadedSnack => 'Уже загружено!';

  @override
  String get downloadCompleteSnack => 'Загрузка завершена!';

  @override
  String get downloadErrorSnack => 'Ошибка загрузки';

  @override
  String get nowPlayingLabel => 'Сейчас играет';

  @override
  String get selectSurahPlaceholder => 'Выберите суру';

  @override
  String get textModeLabel => 'Текст';

  @override
  String get coverModeLabel => 'Обложка';

  @override
  String get noSurahPlaceholder => 'Нет суры';

  @override
  String get selectReciterPlaceholder => 'Выберите чтеца';

  @override
  String speedLabel(String speed) {
    return 'Скорость ${speed}x';
  }

  @override
  String get timerLabel => 'Таймер';

  @override
  String get timerFeatureName => 'Таймер';

  @override
  String get translationLabel => 'Перевод';

  @override
  String comingSoonMessage(String feature) {
    return '$feature скоро будет доступно.';
  }

  @override
  String get downloadLabel => 'Скачать';

  @override
  String get downloadedLabel => 'Скачано';

  @override
  String get textAndTranslationTitle => 'Текст и перевод';

  @override
  String get textsUnavailable => 'Тексты недоступны';

  @override
  String verseNumberLabel(int num) {
    return 'Аят $num';
  }

  @override
  String get tafsirAlMukhtasarHeader => 'ТАФСИР · АЛЬ-МУХТАСАР';

  @override
  String get arabicLangLabel => 'Арабский';

  @override
  String get phoneticLangLabel => 'Фонетика';

  @override
  String get frenchLangLabel => 'Французский';

  @override
  String verseOfTotal(int current, int total) {
    return 'Аят $current из $total';
  }

  @override
  String get letterDetailPositionsTitle => '4 позиции в слове';

  @override
  String get shortVowelsShortTitle => 'Краткие огласовки (Харакат)';

  @override
  String get longVowelsShortTitle => 'Долгие гласные (Мадд)';

  @override
  String get shaddaShortTitle => 'Шадда (удвоенная согласная)';

  @override
  String letterIndexOfTotal(int id, int total) {
    return 'Буква $id / $total';
  }

  @override
  String phoneticSoundLabel(String phonetic) {
    return 'Звук: [$phonetic]';
  }

  @override
  String get nonConnectorLetterNote =>
      'Несоединяемая буква: никогда не соединяется со следующей буквой.';

  @override
  String get posIsolatedLabel => 'Отдельная';

  @override
  String get posIsolatedHint => 'Одна';

  @override
  String get posInitialLabel => 'Начальная';

  @override
  String get posInitialHint => 'Начало';

  @override
  String get posMedialLabel => 'Срединная';

  @override
  String get posMedialHint => 'Середина';

  @override
  String get posFinalLabel => 'Конечная';

  @override
  String get posFinalHint => 'Конец';

  @override
  String get previousLabel => 'Предыдущая';

  @override
  String get nextLabel => 'Следующая';

  @override
  String get hadithsLoadError => 'Ошибка загрузки хадисов.';

  @override
  String get hadithsSearchError => 'Нет результатов или ошибка соединения.';

  @override
  String get searchHadithHint => 'Поиск темы (напр.: пост...)';

  @override
  String get noHadithFound => 'Хадис не найден.';

  @override
  String get copyHadithTooltip => 'Копировать хадис';

  @override
  String get hadithCopiedSnack => 'Хадис скопирован';

  @override
  String get explanationLabel => 'Пояснение';

  @override
  String get tafsirLoadError => 'Не удалось загрузить тафсир для этой суры.';

  @override
  String get tafsirEditionLoadError =>
      'Не удалось загрузить это издание тафсира.';

  @override
  String get englishLangLabel => 'Английский';

  @override
  String get searchSurahEllipsis => 'Поиск суры...';

  @override
  String get verseSearchHint => '№ аята или ключевое слово...';

  @override
  String get retryLabel => 'Повторить';

  @override
  String get noMatchingVerse => 'Подходящий аят не найден.';

  @override
  String get tafsirUnavailableForVerse => 'Тафсир для этого аята недоступен.';

  @override
  String get copyTooltip => 'Копировать';

  @override
  String get verseAndTafsirCopiedSnack => 'Аят и тафсир скопированы';

  @override
  String get tafsirCapsHeader => 'ТАФСИР';

  @override
  String get hifzTabMemorize => 'Учить';

  @override
  String get hifzTabQuiz => 'Тест';

  @override
  String get hifzTabReviews => 'Повторы';

  @override
  String get versesLoadError =>
      'Не удалось загрузить аяты. Проверьте соединение.';

  @override
  String get hifzScreenTitle => 'Заучивание';

  @override
  String get verseAudioError => 'Не удалось воспроизвести аудио аята.';

  @override
  String memorizedProgressCount(int mem, int total) {
    return 'Выучено аятов: $mem / $total';
  }

  @override
  String pagesRangeLabel(String start, String end) {
    return 'Страницы $start–$end';
  }

  @override
  String revelationOrderLabel(String order) {
    return 'Нисп. №$order';
  }

  @override
  String get maskVisible => 'Видно';

  @override
  String get maskHints => 'Подсказки';

  @override
  String get maskHidden => 'Скрыто';

  @override
  String get simpleArabicLabel => 'Простой';

  @override
  String get translationLangTooltip => 'Язык перевода';

  @override
  String get hideTranslation => 'Скрыть перевод';

  @override
  String get showTranslation => 'Показать перевод';

  @override
  String verseIndexOfTotal(int current, int total) {
    return 'Аят $current / $total';
  }

  @override
  String get sajdahObligatory => 'Обязательный сажда';

  @override
  String get sajdahRecommended => 'Желательный сажда';

  @override
  String get hideTafsir => 'Скрыть тафсир';

  @override
  String showTafsirCount(int count) {
    return 'Показать тафсир ($count)';
  }

  @override
  String get pauseLabel => 'Пауза';

  @override
  String repeatProgress(int count, int target) {
    return 'Повтор $count/$target';
  }

  @override
  String get scheduledReview12h => 'Запланировано к повторению (12ч)';

  @override
  String get needsReviewLabel => 'Повторить';

  @override
  String get reviewedLabel => 'Повторено';

  @override
  String get memorizedLabel => 'Выучено';

  @override
  String get quizMinVersesMsg =>
      'Выберите суру минимум с 4 аятами для начала теста.';

  @override
  String quizScoreLabel(int score, int total) {
    return 'Счёт: $score / $total';
  }

  @override
  String get anotherQuestionLabel => 'Другой вопрос';

  @override
  String get quizPromptNextVerse => 'КАКОЙ СЛЕДУЮЩИЙ АЯТ?';

  @override
  String get quizPromptTranslation => 'КАКОЙ ПЕРЕВОД СООТВЕТСТВУЕТ?';

  @override
  String get nextQuestionLabel => 'Следующий вопрос';

  @override
  String get randomVerseTitle => 'Случайный аят (Jaloot)';

  @override
  String get drawVerseLabel => 'Выбрать аят';

  @override
  String get memorizedVersesStat => 'Выученные аяты';

  @override
  String get toReviewTodayStat => 'Повторить сегодня';

  @override
  String get reviewsEmptyHint =>
      'Отметьте аяты как «Выучено» на вкладке Учить, чтобы включить интервальное повторение.';

  @override
  String get toReviewNowHeader => 'ПОВТОРИТЬ СЕЙЧАС';

  @override
  String get memorizedVersesHeader => 'ВЫУЧЕННЫЕ АЯТЫ';

  @override
  String surahVerseLabel(String surah, int verse) {
    return '$surah · Аят $verse';
  }

  @override
  String get reviewDueLabel => 'Пора повторить';

  @override
  String srsLevelLabel(int level) {
    return 'Уровень SRS $level';
  }
}
