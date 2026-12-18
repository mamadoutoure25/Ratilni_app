// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get letters => '28 letras, vocales y unión';

  @override
  String get slow => 'Lento';

  @override
  String get normal => 'Normal';

  @override
  String get alphabet => 'alfabeto';

  @override
  String get vowels => 'vocales';

  @override
  String get assembly => 'unión';

  @override
  String get allLetters => 'Todas (28)';

  @override
  String get nonConnectors => 'No se unen (6)';

  @override
  String get nonConnectingLettersRule =>
      'Estas 6 letras (ا, د, ذ, ر, ز, و) nunca se unen a la letra siguiente.';

  @override
  String get tapLetterHint =>
      'Toca una letra para ver sus 4 posiciones, sus vocales y escucharla.';

  @override
  String get chooseLetterVowelsPrompt =>
      'Elige una letra para probar todas sus vocales:';

  @override
  String get learnToRead => 'Aprender a leer';

  @override
  String get shortVowelsTitle => 'Vocales cortas (Harakat / التشكيل)';

  @override
  String get shortVowelsSubtitle =>
      'Signos combinantes colocados arriba o abajo.';

  @override
  String get fathaLabel => 'Fatha (ـَ)';

  @override
  String get fathaSound => 'Sonido [a] corto';

  @override
  String get kasraLabel => 'Kasra (ـِ)';

  @override
  String get kasraSound => 'Sonido [i] corto';

  @override
  String get dammaLabel => 'Damma (ـُ)';

  @override
  String get dammaSound => 'Sonido [u] corto';

  @override
  String get sukunLabel => 'Sukun (ـْ)';

  @override
  String get sukunSound => 'Consonante sin vocal';

  @override
  String get longVowelsTitle => 'Vocales largas (Madd — Nivel 2)';

  @override
  String get longVowelsSubtitle => 'Alargamiento del sonido con ا, ي o و.';

  @override
  String get maddAlifLabel => 'Madd Alif';

  @override
  String get maddAlifSound => 'Sonido [ā] largo';

  @override
  String get maddYaLabel => 'Madd Ya';

  @override
  String get maddYaSound => 'Sonido [ī] largo';

  @override
  String get maddWawLabel => 'Madd Waw';

  @override
  String get maddWawSound => 'Sonido [ū] largo';

  @override
  String get tanweenTitle => 'Tanween (Doble vocal final)';

  @override
  String get tanweenSubtitle =>
      'Añade un sonido nasal [n] al final de la palabra.';

  @override
  String get fathatanLabel => 'Fathatan (ـً)';

  @override
  String get fathatanSound => 'Sonido [an]';

  @override
  String get kasratanLabel => 'Kasratan (ـٍ)';

  @override
  String get kasratanSound => 'Sonido [in]';

  @override
  String get dammatanLabel => 'Dammatan (ـٌ)';

  @override
  String get dammatanSound => 'Sonido [un]';

  @override
  String get shaddaTitle => 'Shadda (ـّ — Consonante doblada)';

  @override
  String get shaddaSubtitle => 'Duplica el énfasis en la consonante.';

  @override
  String get shaddaFathaLabel => 'Shadda + Fatha';

  @override
  String get shaddaFathaSound => 'Doble + [a]';

  @override
  String get shaddaKasraLabel => 'Shadda + Kasra';

  @override
  String get shaddaKasraSound => 'Doble + [i]';

  @override
  String get shaddaDammaLabel => 'Shadda + Damma';

  @override
  String get shaddaDammaSound => 'Doble + [u]';

  @override
  String get progressiveWordsTitle =>
      'Palabras progresivas (Sílabas → Palabra unida)';

  @override
  String get allFilter => 'Todas';

  @override
  String levelLabel(int level) {
    return 'Nivel $level';
  }

  @override
  String get listenWord => 'Escuchar la palabra';

  @override
  String get step1TapSyllables => 'Paso 1 — Toca cada sílaba:';

  @override
  String get step2AssembleWord => 'Paso 2 — Unir la palabra';

  @override
  String get freeAssemblerTitle => 'Taller de ensamblaje libre';

  @override
  String get freeAssemblerSubtitle =>
      'Elige una vocal y añade letras para ver cómo se forma la palabra.';

  @override
  String get speakTooltip => 'Leer';

  @override
  String get clearTooltip => 'Borrar';

  @override
  String get tapLettersBelowHint => 'Toca las letras de abajo';

  @override
  String get navHome => 'Inicio';

  @override
  String get navSurahs => 'Suras';

  @override
  String get navFavorites => 'Favoritos';

  @override
  String get navHadiths => 'Hadices';

  @override
  String get navMore => 'Más';

  @override
  String get welcomeTagline => 'CORÁN · RECITACIONES · HADICES';

  @override
  String get welcomeSubtitle => 'Escucha. Reflexiona. Vive mejor.';

  @override
  String get welcomeReminderLabel => 'RECORDATORIO DEL DÍA';

  @override
  String get welcomeQuote =>
      '« Y ciertamente hemos facilitado el Corán para el recuerdo. »';

  @override
  String get welcomeQuoteSource => 'Sura Al-Qamar · 54:17';

  @override
  String get welcomeStartListening => 'Empezar a escuchar';

  @override
  String get homeResumeTitle => 'Para continuar';

  @override
  String get homeNextTitle => 'Escuchar después';

  @override
  String get homeGreeting => 'As-salamu alaykum';

  @override
  String get changeLanguageTooltip => 'Cambiar de idioma';

  @override
  String get homeSearchHint => 'Buscar una sura o número...';

  @override
  String get statusNowPlaying => 'REPRODUCIENDO';

  @override
  String get statusDiscover => 'DESCUBRIR';

  @override
  String surahNumberLabel(String number) {
    return 'Sura $number';
  }

  @override
  String get openPlayer => 'Abrir reproductor';

  @override
  String get listen => 'Escuchar';

  @override
  String get memorizeTitle => 'Memorizar';

  @override
  String get memorizeSubtitleShort => 'Hifz, ocultar y quiz';

  @override
  String get tafsirTitleShort => 'Tafsir';

  @override
  String get tafsirSubtitleShort => 'FR, Árabe e Inglés';

  @override
  String get recitersTitle => 'Recitadores';

  @override
  String voicesAvailableCount(int count) {
    return '$count voces disponibles';
  }

  @override
  String get offlineTitle => 'Sin conexión';

  @override
  String get savedSurahsSubtitle => 'Suras guardadas';

  @override
  String get learnArabicAlphabetTitle => 'Aprender el alfabeto árabe';

  @override
  String get learnArabicAlphabetSubtitle =>
      '28 letras, 4 posiciones, vocales y unión';

  @override
  String get verseOfDayLabel => 'VERSÍCULO DEL DÍA';

  @override
  String get verseOfDayQuote =>
      '« En verdad, en el recuerdo de Allah encuentran sosiego los corazones. »';

  @override
  String get verseOfDaySource => 'Sura Ar-Ra\'d · 13:28';

  @override
  String get seeAll => 'Ver todo';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get moreAppSubtitle => 'Corán Audio y Hadices';

  @override
  String get moreSectionLibrary => 'Biblioteca y Preferencias';

  @override
  String get moreMemorizationTitle => 'Memorización y Hifz';

  @override
  String get moreMemorizationSubtitle => 'Repetición espaciada, ocultar y quiz';

  @override
  String get moreTafsirTitle => 'Tafsir de suras y versículos';

  @override
  String get moreTafsirSubtitle => 'Francés (Al-Mukhtasar), Árabe e Inglés';

  @override
  String get moreLearnArabicTitle => 'Aprender a leer árabe';

  @override
  String get chooseVoice => 'Elegir una voz';

  @override
  String get moreOfflineDownloadsTitle => 'Descargas sin conexión';

  @override
  String get moreOfflineDownloadsSubtitle => 'Gestionar suras guardadas';

  @override
  String get appearanceTitle => 'Apariencia';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get notificationsTitle => 'Notificaciones';

  @override
  String get notificationsSubtitle => 'Gestionar alertas';

  @override
  String get aboutSectionTitle => 'Acerca de';

  @override
  String get aboutRatilni => 'Acerca de Ratilni';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get rateApp => 'Valorar la aplicación';

  @override
  String get chooseLanguageTitle => 'Elegir idioma';

  @override
  String get makkiTab => 'Mequíes';

  @override
  String get madaniTab => 'Medinesas';

  @override
  String get searchSurahHint => 'Nombre o número de sura';

  @override
  String get noSurahFound => 'No se encontró ninguna sura';

  @override
  String get tryAnotherSearch => 'Prueba otro nombre o número.';

  @override
  String get myFavoritesTitle => 'Mis favoritos';

  @override
  String surahsCountTab(int count) {
    return 'Suras ($count)';
  }

  @override
  String recitersCountTab(int count) {
    return 'Recitadores ($count)';
  }

  @override
  String get noFavoriteSurahTitle => 'Ninguna sura en favoritos';

  @override
  String get noFavoriteSurahSubtitle =>
      'Toca el corazón en el reproductor para encontrar aquí tus suras preferidas.';

  @override
  String savedSurahsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suras guardadas',
      one: '1 sura guardada',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteReciterTitle => 'Ningún recitador en favoritos';

  @override
  String get noFavoriteReciterSubtitle =>
      'Toca el corazón de un recitador para encontrarlo rápidamente aquí.';

  @override
  String reciterSelectedSnack(String name) {
    return '$name seleccionado';
  }

  @override
  String get makkiLabel => 'Mequí';

  @override
  String get madaniLabel => 'Medinesa';

  @override
  String pageShort(int page) {
    return 'p.$page';
  }

  @override
  String get deleteDownloadTitle => '¿Eliminar la descarga?';

  @override
  String deleteDownloadMessage(String surah, String reciter) {
    return '$surah ($reciter) ya no estará disponible sin conexión.';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String downloadDeletedSnack(String surah) {
    return '$surah eliminada.';
  }

  @override
  String get noDownloadsTitle => 'Ninguna sura descargada';

  @override
  String get noDownloadsSubtitle =>
      'Descarga suras desde el reproductor para escucharlas sin conexión.';

  @override
  String get searchReciterHint => 'Buscar un recitador';

  @override
  String get surahFilterLabel => 'Sura';

  @override
  String get rewayaFilterLabel => 'Lectura';

  @override
  String get noReciterFound => 'No se encontró ningún recitador';

  @override
  String get clearFilters => 'Borrar filtros';

  @override
  String get chooseSurahTitle => 'Elegir una sura';

  @override
  String get chooseRewayaTitle => 'Elegir una lectura (rewaya)';

  @override
  String get noFilterItemsAvailable =>
      'No hay elementos disponibles para este filtro.';

  @override
  String get alreadyDownloadedSnack => '¡Ya descargado!';

  @override
  String get downloadCompleteSnack => '¡Descarga completada!';

  @override
  String get downloadErrorSnack => 'Error de descarga';

  @override
  String get nowPlayingLabel => 'Reproduciendo';

  @override
  String get selectSurahPlaceholder => 'Selecciona una sura';

  @override
  String get textModeLabel => 'Texto';

  @override
  String get coverModeLabel => 'Portada';

  @override
  String get noSurahPlaceholder => 'Ninguna sura';

  @override
  String get selectReciterPlaceholder => 'Selecciona un recitador';

  @override
  String speedLabel(String speed) {
    return 'Velocidad ${speed}x';
  }

  @override
  String get timerLabel => 'Temporizador';

  @override
  String get timerFeatureName => 'El temporizador';

  @override
  String get translationLabel => 'Traducción';

  @override
  String comingSoonMessage(String feature) {
    return '$feature estará disponible próximamente.';
  }

  @override
  String get downloadLabel => 'Descargar';

  @override
  String get downloadedLabel => 'Descargado';

  @override
  String get textAndTranslationTitle => 'Texto y traducción';

  @override
  String get textsUnavailable => 'Textos no disponibles';

  @override
  String verseNumberLabel(int num) {
    return 'Versículo $num';
  }

  @override
  String get tafsirAlMukhtasarHeader => 'TAFSIR · AL-MUKHTASAR';

  @override
  String get arabicLangLabel => 'Árabe';

  @override
  String get phoneticLangLabel => 'Fonética';

  @override
  String get frenchLangLabel => 'Francés';

  @override
  String verseOfTotal(int current, int total) {
    return 'Versículo $current de $total';
  }

  @override
  String get letterDetailPositionsTitle => 'Las 4 posiciones en la palabra';

  @override
  String get shortVowelsShortTitle => 'Vocales cortas (Harakat)';

  @override
  String get longVowelsShortTitle => 'Vocales largas (Madd)';

  @override
  String get shaddaShortTitle => 'Shadda (Consonante doblada)';

  @override
  String letterIndexOfTotal(int id, int total) {
    return 'Letra $id / $total';
  }

  @override
  String phoneticSoundLabel(String phonetic) {
    return 'Sonido: [$phonetic]';
  }

  @override
  String get nonConnectorLetterNote =>
      'Letra no conectora: nunca se une a la letra siguiente.';

  @override
  String get posIsolatedLabel => 'Aislada';

  @override
  String get posIsolatedHint => 'Sola';

  @override
  String get posInitialLabel => 'Inicial';

  @override
  String get posInitialHint => 'Inicio';

  @override
  String get posMedialLabel => 'Media';

  @override
  String get posMedialHint => 'Medio';

  @override
  String get posFinalLabel => 'Final';

  @override
  String get posFinalHint => 'Fin';

  @override
  String get previousLabel => 'Anterior';

  @override
  String get nextLabel => 'Siguiente';

  @override
  String get hadithsLoadError => 'Error al cargar los Hadices.';

  @override
  String get hadithsSearchError => 'Sin resultados o error de conexión.';

  @override
  String get searchHadithHint => 'Buscar un tema (ej: ayuno...)';

  @override
  String get noHadithFound => 'No se encontró ningún Hadiz.';

  @override
  String get copyHadithTooltip => 'Copiar hadiz';

  @override
  String get hadithCopiedSnack => 'Hadiz copiado';

  @override
  String get explanationLabel => 'Explicación';

  @override
  String get tafsirLoadError => 'No se pudo cargar el Tafsir para esta sura.';

  @override
  String get tafsirEditionLoadError =>
      'No se pudo cargar esta edición de Tafsir.';

  @override
  String get englishLangLabel => 'Inglés';

  @override
  String get searchSurahEllipsis => 'Buscar una sura...';

  @override
  String get verseSearchHint => 'N° de versículo o palabra clave...';

  @override
  String get retryLabel => 'Reintentar';

  @override
  String get noMatchingVerse => 'Ningún versículo coincidente.';

  @override
  String get tafsirUnavailableForVerse =>
      'Tafsir no disponible para este versículo.';

  @override
  String get copyTooltip => 'Copiar';

  @override
  String get verseAndTafsirCopiedSnack => 'Versículo y Tafsir copiados';

  @override
  String get tafsirCapsHeader => 'TAFSIR';

  @override
  String get hifzTabMemorize => 'Memorizar';

  @override
  String get hifzTabQuiz => 'Quiz';

  @override
  String get hifzTabReviews => 'Repasos';

  @override
  String get versesLoadError =>
      'No se pudieron cargar los versículos. Comprueba tu conexión.';

  @override
  String get hifzScreenTitle => 'Memorización';

  @override
  String get verseAudioError => 'No se pudo reproducir el audio del versículo.';

  @override
  String memorizedProgressCount(int mem, int total) {
    return '$mem / $total versículos memorizados';
  }

  @override
  String pagesRangeLabel(String start, String end) {
    return 'Páginas $start–$end';
  }

  @override
  String revelationOrderLabel(String order) {
    return 'Rev. n°$order';
  }

  @override
  String get maskVisible => 'Visible';

  @override
  String get maskHints => 'Pistas';

  @override
  String get maskHidden => 'Oculto';

  @override
  String get simpleArabicLabel => 'Simple';

  @override
  String get translationLangTooltip => 'Idioma de traducción';

  @override
  String get hideTranslation => 'Ocultar traducción';

  @override
  String get showTranslation => 'Mostrar traducción';

  @override
  String verseIndexOfTotal(int current, int total) {
    return 'Versículo $current / $total';
  }

  @override
  String get sajdahObligatory => 'Sajdah obligatoria';

  @override
  String get sajdahRecommended => 'Sajdah recomendada';

  @override
  String get hideTafsir => 'Ocultar Tafsir';

  @override
  String showTafsirCount(int count) {
    return 'Ver Tafsir ($count)';
  }

  @override
  String get pauseLabel => 'Pausa';

  @override
  String repeatProgress(int count, int target) {
    return 'Repetir $count/$target';
  }

  @override
  String get scheduledReview12h => 'Programado para repaso (12h)';

  @override
  String get needsReviewLabel => 'Repasar';

  @override
  String get reviewedLabel => 'Repasado';

  @override
  String get memorizedLabel => 'Memorizado';

  @override
  String get quizMinVersesMsg =>
      'Selecciona una sura con al menos 4 versículos para iniciar el quiz.';

  @override
  String quizScoreLabel(int score, int total) {
    return 'Puntuación: $score / $total';
  }

  @override
  String get anotherQuestionLabel => 'Otra pregunta';

  @override
  String get quizPromptNextVerse => '¿CUÁL ES EL SIGUIENTE VERSÍCULO?';

  @override
  String get quizPromptTranslation => '¿QUÉ TRADUCCIÓN CORRESPONDE?';

  @override
  String get nextQuestionLabel => 'Siguiente pregunta';

  @override
  String get randomVerseTitle => 'Versículo aleatorio (Jaloot)';

  @override
  String get drawVerseLabel => 'Sacar un versículo';

  @override
  String get memorizedVersesStat => 'Versículos memorizados';

  @override
  String get toReviewTodayStat => 'Para repasar hoy';

  @override
  String get reviewsEmptyHint =>
      'Marca versículos como «Memorizado» en la pestaña Memorizar para activar la repetición espaciada.';

  @override
  String get toReviewNowHeader => 'PARA REPASAR AHORA';

  @override
  String get memorizedVersesHeader => 'VERSÍCULOS MEMORIZADOS';

  @override
  String surahVerseLabel(String surah, int verse) {
    return '$surah · Versículo $verse';
  }

  @override
  String get reviewDueLabel => 'Repaso pendiente';

  @override
  String srsLevelLabel(int level) {
    return 'Nivel SRS $level';
  }
}
