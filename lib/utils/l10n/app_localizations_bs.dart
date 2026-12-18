// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bosnian (`bs`).
class AppLocalizationsBs extends AppLocalizations {
  AppLocalizationsBs([String locale = 'bs']) : super(locale);

  @override
  String get letters => '28 slova, vokali i spajanje';

  @override
  String get slow => 'Sporo';

  @override
  String get normal => 'Normalno';

  @override
  String get alphabet => 'Alfabet';

  @override
  String get vowels => 'Vokali';

  @override
  String get assembly => 'Spajanje';

  @override
  String get allLetters => 'Sva (28)';

  @override
  String get nonConnectors => 'Nespojiva (6)';

  @override
  String get nonConnectingLettersRule =>
      'Ovih 6 slova (ا, د, ذ, ر, ز, و) nikada se ne spajaju sa sljedećim slovom.';

  @override
  String get tapLetterHint =>
      'Dodirnite slovo da vidite njegova 4 oblika, vokale i poslušate ga.';

  @override
  String get chooseLetterVowelsPrompt =>
      'Izaberite slovo da isprobate sve njegove vokale:';

  @override
  String get learnToRead => 'Nauči čitati';

  @override
  String get shortVowelsTitle => 'Kratki vokali (Harakat / التشكيل)';

  @override
  String get shortVowelsSubtitle =>
      'Znakovi koji se pišu iznad ili ispod slova.';

  @override
  String get fathaLabel => 'Fatha (ـَ)';

  @override
  String get fathaSound => 'Kratki glas [a]';

  @override
  String get kasraLabel => 'Kasra (ـِ)';

  @override
  String get kasraSound => 'Kratki glas [i]';

  @override
  String get dammaLabel => 'Damma (ـُ)';

  @override
  String get dammaSound => 'Kratki glas [u]';

  @override
  String get sukunLabel => 'Sukun (ـْ)';

  @override
  String get sukunSound => 'Suglasnik bez vokala';

  @override
  String get longVowelsTitle => 'Dugi vokali (Madd — Nivo 2)';

  @override
  String get longVowelsSubtitle => 'Produžavanje glasa pomoću ا, ي ili و.';

  @override
  String get maddAlifLabel => 'Madd Alif';

  @override
  String get maddAlifSound => 'Dugi glas [ā]';

  @override
  String get maddYaLabel => 'Madd Ya';

  @override
  String get maddYaSound => 'Dugi glas [ī]';

  @override
  String get maddWawLabel => 'Madd Waw';

  @override
  String get maddWawSound => 'Dugi glas [ū]';

  @override
  String get tanweenTitle => 'Tanween (Dvostruki završni vokal)';

  @override
  String get tanweenSubtitle => 'Dodaje nazalni glas [n] na kraju riječi.';

  @override
  String get fathatanLabel => 'Fathatan (ـً)';

  @override
  String get fathatanSound => 'Glas [an]';

  @override
  String get kasratanLabel => 'Kasratan (ـٍ)';

  @override
  String get kasratanSound => 'Glas [in]';

  @override
  String get dammatanLabel => 'Dammatan (ـٌ)';

  @override
  String get dammatanSound => 'Glas [un]';

  @override
  String get shaddaTitle => 'Shadda (ـّ — Udvojeni suglasnik)';

  @override
  String get shaddaSubtitle => 'Udvojeno naglašava suglasnik.';

  @override
  String get shaddaFathaLabel => 'Shadda + Fatha';

  @override
  String get shaddaFathaSound => 'Dvostruko + [a]';

  @override
  String get shaddaKasraLabel => 'Shadda + Kasra';

  @override
  String get shaddaKasraSound => 'Dvostruko + [i]';

  @override
  String get shaddaDammaLabel => 'Shadda + Damma';

  @override
  String get shaddaDammaSound => 'Dvostruko + [u]';

  @override
  String get progressiveWordsTitle =>
      'Progresivne riječi (Slogovi → Spojena riječ)';

  @override
  String get allFilter => 'Sve';

  @override
  String levelLabel(int level) {
    return 'Nivo $level';
  }

  @override
  String get listenWord => 'Poslušaj riječ';

  @override
  String get step1TapSyllables => 'Korak 1 — Dodirnite svaki slog:';

  @override
  String get step2AssembleWord => 'Korak 2 — Sastavite riječ';

  @override
  String get freeAssemblerTitle => 'Radionica slobodnog spajanja';

  @override
  String get freeAssemblerSubtitle =>
      'Izaberite vokal i dodajte slova da vidite kako nastaje riječ.';

  @override
  String get speakTooltip => 'Izgovori';

  @override
  String get clearTooltip => 'Obriši';

  @override
  String get tapLettersBelowHint => 'Dodirnite slova ispod';

  @override
  String get navHome => 'Početna';

  @override
  String get navSurahs => 'Sure';

  @override
  String get navFavorites => 'Omiljeno';

  @override
  String get navHadiths => 'Hadisi';

  @override
  String get navMore => 'Više';

  @override
  String get welcomeTagline => 'KUR\'AN · UČENJA · HADISI';

  @override
  String get welcomeSubtitle => 'Slušaj. Razmišljaj. Živi bolje.';

  @override
  String get welcomeReminderLabel => 'DNEVNI PODSJETNIK';

  @override
  String get welcomeQuote => '«A Mi smo Kur\'an učinili dostupnim za pouku.»';

  @override
  String get welcomeQuoteSource => 'Sura Al-Qamar · 54:17';

  @override
  String get welcomeStartListening => 'Počni slušati';

  @override
  String get homeResumeTitle => 'Nastavi slušati';

  @override
  String get homeNextTitle => 'Slušaj sljedeće';

  @override
  String get homeGreeting => 'Es-selamu alejkum';

  @override
  String get changeLanguageTooltip => 'Promijeni jezik';

  @override
  String get homeSearchHint => 'Pretraži suru ili broj...';

  @override
  String get statusNowPlaying => 'SADA SVIRA';

  @override
  String get statusDiscover => 'OTKRIJ';

  @override
  String surahNumberLabel(String number) {
    return 'Sura $number';
  }

  @override
  String get openPlayer => 'Otvori plejer';

  @override
  String get listen => 'Slušaj';

  @override
  String get memorizeTitle => 'Uči napamet';

  @override
  String get memorizeSubtitleShort => 'Hifz, skrivanje i kviz';

  @override
  String get tafsirTitleShort => 'Tefsir';

  @override
  String get tafsirSubtitleShort => 'FR, Arapski i Engleski';

  @override
  String get recitersTitle => 'Učači';

  @override
  String voicesAvailableCount(int count) {
    return '$count dostupnih glasova';
  }

  @override
  String get offlineTitle => 'Offline';

  @override
  String get savedSurahsSubtitle => 'Sačuvane sure';

  @override
  String get learnArabicAlphabetTitle => 'Nauči arapsko pismo';

  @override
  String get learnArabicAlphabetSubtitle =>
      '28 slova, 4 položaja, vokali i spajanje';

  @override
  String get verseOfDayLabel => 'AJET DANA';

  @override
  String get verseOfDayQuote =>
      '«A srca se doista, kad se Allah spomene, smiruju.»';

  @override
  String get verseOfDaySource => 'Sura Ar-Ra\'d · 13:28';

  @override
  String get seeAll => 'Vidi sve';

  @override
  String get themeLight => 'Svijetla';

  @override
  String get themeDark => 'Tamna';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get moreAppSubtitle => 'Audio Kur\'an i Hadisi';

  @override
  String get moreSectionLibrary => 'Biblioteka i Postavke';

  @override
  String get moreMemorizationTitle => 'Pamćenje i Hifz';

  @override
  String get moreMemorizationSubtitle =>
      'Ponavljanje s razmakom, skrivanje i kviz';

  @override
  String get moreTafsirTitle => 'Tefsir sura i ajeta';

  @override
  String get moreTafsirSubtitle =>
      'Francuski (Al-Mukhtasar), Arapski i Engleski';

  @override
  String get moreLearnArabicTitle => 'Nauči čitati arapski';

  @override
  String get chooseVoice => 'Izaberi glas';

  @override
  String get moreOfflineDownloadsTitle => 'Offline preuzimanja';

  @override
  String get moreOfflineDownloadsSubtitle => 'Upravljaj sačuvanim surama';

  @override
  String get appearanceTitle => 'Izgled';

  @override
  String get languageTitle => 'Jezik';

  @override
  String get notificationsTitle => 'Obavještenja';

  @override
  String get notificationsSubtitle => 'Upravljaj upozorenjima';

  @override
  String get aboutSectionTitle => 'O aplikaciji';

  @override
  String get aboutRatilni => 'O Ratilni';

  @override
  String get privacyPolicy => 'Politika privatnosti';

  @override
  String get rateApp => 'Ocijeni aplikaciju';

  @override
  String get chooseLanguageTitle => 'Izaberi jezik';

  @override
  String get makkiTab => 'Mekanske';

  @override
  String get madaniTab => 'Medinske';

  @override
  String get searchSurahHint => 'Ime ili broj sure';

  @override
  String get noSurahFound => 'Nijedna sura nije pronađena';

  @override
  String get tryAnotherSearch => 'Pokušajte drugo ime ili broj.';

  @override
  String get myFavoritesTitle => 'Moje omiljene';

  @override
  String surahsCountTab(int count) {
    return 'Sure ($count)';
  }

  @override
  String recitersCountTab(int count) {
    return 'Učači ($count)';
  }

  @override
  String get noFavoriteSurahTitle => 'Nema omiljene sure';

  @override
  String get noFavoriteSurahSubtitle =>
      'Dodirnite srce u plejeru da ovdje pronađete omiljene sure.';

  @override
  String savedSurahsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sačuvanih sura',
      one: '1 sačuvana sura',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteReciterTitle => 'Nema omiljenog učača';

  @override
  String get noFavoriteReciterSubtitle =>
      'Dodirnite srce učača da ga ovdje brzo pronađete.';

  @override
  String reciterSelectedSnack(String name) {
    return '$name izabran';
  }

  @override
  String get makkiLabel => 'Mekanska';

  @override
  String get madaniLabel => 'Medinska';

  @override
  String pageShort(int page) {
    return 'str.$page';
  }

  @override
  String get deleteDownloadTitle => 'Obrisati preuzimanje?';

  @override
  String deleteDownloadMessage(String surah, String reciter) {
    return '$surah ($reciter) više neće biti dostupna offline.';
  }

  @override
  String get cancel => 'Otkaži';

  @override
  String get delete => 'Obriši';

  @override
  String downloadDeletedSnack(String surah) {
    return '$surah obrisana.';
  }

  @override
  String get noDownloadsTitle => 'Nema preuzetih sura';

  @override
  String get noDownloadsSubtitle =>
      'Preuzmite sure iz plejera za slušanje bez interneta.';

  @override
  String get searchReciterHint => 'Pretraži učača';

  @override
  String get surahFilterLabel => 'Sura';

  @override
  String get rewayaFilterLabel => 'Kiraet';

  @override
  String get noReciterFound => 'Nijedan učač nije pronađen';

  @override
  String get clearFilters => 'Očisti filtere';

  @override
  String get chooseSurahTitle => 'Izaberi suru';

  @override
  String get chooseRewayaTitle => 'Izaberi kiraet (rivajet)';

  @override
  String get noFilterItemsAvailable => 'Nema stavki za ovaj filter.';

  @override
  String get alreadyDownloadedSnack => 'Već preuzeto!';

  @override
  String get downloadCompleteSnack => 'Preuzimanje završeno!';

  @override
  String get downloadErrorSnack => 'Greška pri preuzimanju';

  @override
  String get nowPlayingLabel => 'Sada svira';

  @override
  String get selectSurahPlaceholder => 'Izaberite suru';

  @override
  String get textModeLabel => 'Tekst';

  @override
  String get coverModeLabel => 'Omot';

  @override
  String get noSurahPlaceholder => 'Nema sure';

  @override
  String get selectReciterPlaceholder => 'Izaberite učača';

  @override
  String speedLabel(String speed) {
    return 'Brzina ${speed}x';
  }

  @override
  String get timerLabel => 'Tajmer';

  @override
  String get timerFeatureName => 'Tajmer';

  @override
  String get translationLabel => 'Prijevod';

  @override
  String comingSoonMessage(String feature) {
    return '$feature će uskoro biti dostupno.';
  }

  @override
  String get downloadLabel => 'Preuzmi';

  @override
  String get downloadedLabel => 'Preuzeto';

  @override
  String get textAndTranslationTitle => 'Tekst i prijevod';

  @override
  String get textsUnavailable => 'Tekstovi nisu dostupni';

  @override
  String verseNumberLabel(int num) {
    return 'Ajet $num';
  }

  @override
  String get tafsirAlMukhtasarHeader => 'TEFSIR · AL-MUKHTASAR';

  @override
  String get arabicLangLabel => 'Arapski';

  @override
  String get phoneticLangLabel => 'Fonetika';

  @override
  String get frenchLangLabel => 'Francuski';

  @override
  String verseOfTotal(int current, int total) {
    return 'Ajet $current od $total';
  }

  @override
  String get letterDetailPositionsTitle => '4 položaja u riječi';

  @override
  String get shortVowelsShortTitle => 'Kratki vokali (Harakat)';

  @override
  String get longVowelsShortTitle => 'Dugi vokali (Madd)';

  @override
  String get shaddaShortTitle => 'Shadda (Udvojeni suglasnik)';

  @override
  String letterIndexOfTotal(int id, int total) {
    return 'Slovo $id / $total';
  }

  @override
  String phoneticSoundLabel(String phonetic) {
    return 'Glas: [$phonetic]';
  }

  @override
  String get nonConnectorLetterNote =>
      'Nespojivo slovo: nikada se ne spaja sa sljedećim slovom.';

  @override
  String get posIsolatedLabel => 'Izolirano';

  @override
  String get posIsolatedHint => 'Samo';

  @override
  String get posInitialLabel => 'Početno';

  @override
  String get posInitialHint => 'Početak';

  @override
  String get posMedialLabel => 'Srednje';

  @override
  String get posMedialHint => 'Sredina';

  @override
  String get posFinalLabel => 'Završno';

  @override
  String get posFinalHint => 'Kraj';

  @override
  String get previousLabel => 'Prethodno';

  @override
  String get nextLabel => 'Sljedeće';

  @override
  String get hadithsLoadError => 'Greška pri učitavanju hadisa.';

  @override
  String get hadithsSearchError => 'Nema rezultata ili greška veze.';

  @override
  String get searchHadithHint => 'Pretraži temu (npr. post...)';

  @override
  String get noHadithFound => 'Nijedan hadis nije pronađen.';

  @override
  String get copyHadithTooltip => 'Kopiraj hadis';

  @override
  String get hadithCopiedSnack => 'Hadis kopiran';

  @override
  String get explanationLabel => 'Objašnjenje';

  @override
  String get tafsirLoadError => 'Nije moguće učitati tefsir za ovu suru.';

  @override
  String get tafsirEditionLoadError =>
      'Nije moguće učitati ovo izdanje tefsira.';

  @override
  String get englishLangLabel => 'Engleski';

  @override
  String get searchSurahEllipsis => 'Pretraži suru...';

  @override
  String get verseSearchHint => 'Broj ajeta ili ključna riječ...';

  @override
  String get retryLabel => 'Pokušaj ponovo';

  @override
  String get noMatchingVerse => 'Nema odgovarajućeg ajeta.';

  @override
  String get tafsirUnavailableForVerse => 'Tefsir nije dostupan za ovaj ajet.';

  @override
  String get copyTooltip => 'Kopiraj';

  @override
  String get verseAndTafsirCopiedSnack => 'Ajet i tefsir kopirani';

  @override
  String get tafsirCapsHeader => 'TEFSIR';

  @override
  String get hifzTabMemorize => 'Uči';

  @override
  String get hifzTabQuiz => 'Kviz';

  @override
  String get hifzTabReviews => 'Ponavljanja';

  @override
  String get versesLoadError => 'Nije moguće učitati ajete. Provjerite vezu.';

  @override
  String get hifzScreenTitle => 'Pamćenje';

  @override
  String get verseAudioError => 'Nije moguće pustiti audio ajeta.';

  @override
  String memorizedProgressCount(int mem, int total) {
    return '$mem / $total naučenih ajeta';
  }

  @override
  String pagesRangeLabel(String start, String end) {
    return 'Stranice $start–$end';
  }

  @override
  String revelationOrderLabel(String order) {
    return 'Objava #$order';
  }

  @override
  String get maskVisible => 'Vidljivo';

  @override
  String get maskHints => 'Naznake';

  @override
  String get maskHidden => 'Skriveno';

  @override
  String get simpleArabicLabel => 'Jednostavno';

  @override
  String get translationLangTooltip => 'Jezik prijevoda';

  @override
  String get hideTranslation => 'Sakrij prijevod';

  @override
  String get showTranslation => 'Prikaži prijevod';

  @override
  String verseIndexOfTotal(int current, int total) {
    return 'Ajet $current / $total';
  }

  @override
  String get sajdahObligatory => 'Obavezna sedžda';

  @override
  String get sajdahRecommended => 'Preporučena sedžda';

  @override
  String get hideTafsir => 'Sakrij tefsir';

  @override
  String showTafsirCount(int count) {
    return 'Prikaži tefsir ($count)';
  }

  @override
  String get pauseLabel => 'Pauza';

  @override
  String repeatProgress(int count, int target) {
    return 'Ponovi $count/$target';
  }

  @override
  String get scheduledReview12h => 'Zakazano za ponavljanje (12h)';

  @override
  String get needsReviewLabel => 'Ponoviti';

  @override
  String get reviewedLabel => 'Ponovljeno';

  @override
  String get memorizedLabel => 'Naučeno';

  @override
  String get quizMinVersesMsg =>
      'Izaberite suru s najmanje 4 ajeta za pokretanje kviza.';

  @override
  String quizScoreLabel(int score, int total) {
    return 'Rezultat: $score / $total';
  }

  @override
  String get anotherQuestionLabel => 'Drugo pitanje';

  @override
  String get quizPromptNextVerse => 'KOJI JE SLJEDEĆI AJET?';

  @override
  String get quizPromptTranslation => 'KOJI PRIJEVOD ODGOVARA?';

  @override
  String get nextQuestionLabel => 'Sljedeće pitanje';

  @override
  String get randomVerseTitle => 'Nasumični ajet (Jaloot)';

  @override
  String get drawVerseLabel => 'Izvuci ajet';

  @override
  String get memorizedVersesStat => 'Naučeni ajeti';

  @override
  String get toReviewTodayStat => 'Za ponoviti danas';

  @override
  String get reviewsEmptyHint =>
      'Označite ajete kao «Naučeno» u kartici Uči da uključite ponavljanje s razmakom.';

  @override
  String get toReviewNowHeader => 'PONOVITI SADA';

  @override
  String get memorizedVersesHeader => 'NAUČENI AJETI';

  @override
  String surahVerseLabel(String surah, int verse) {
    return '$surah · Ajet $verse';
  }

  @override
  String get reviewDueLabel => 'Vrijeme za ponavljanje';

  @override
  String srsLevelLabel(int level) {
    return 'SRS nivo $level';
  }
}
