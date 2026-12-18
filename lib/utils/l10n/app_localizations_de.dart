// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get letters => '28 Buchstaben, Vokale & Verbindung';

  @override
  String get slow => 'Langsam';

  @override
  String get normal => 'Normal';

  @override
  String get alphabet => 'Alphabet';

  @override
  String get vowels => 'Vokale';

  @override
  String get assembly => 'Verbindung';

  @override
  String get allLetters => 'Alle (28)';

  @override
  String get nonConnectors => 'Nicht verbindend (6)';

  @override
  String get nonConnectingLettersRule =>
      'Diese 6 Buchstaben (ا, د, ذ, ر, ز, و) verbinden sich nie mit dem folgenden Buchstaben.';

  @override
  String get tapLetterHint =>
      'Tippe auf einen Buchstaben, um seine 4 Formen und Vokale zu sehen und ihn zu hören.';

  @override
  String get chooseLetterVowelsPrompt =>
      'Wähle einen Buchstaben, um alle seine Vokale zu testen:';

  @override
  String get learnToRead => 'Lesen lernen';

  @override
  String get shortVowelsTitle => 'Kurze Vokale (Harakat / التشكيل)';

  @override
  String get shortVowelsSubtitle =>
      'Kombinierende Zeichen über oder unter dem Buchstaben.';

  @override
  String get fathaLabel => 'Fatha (ـَ)';

  @override
  String get fathaSound => 'Kurzer [a]-Laut';

  @override
  String get kasraLabel => 'Kasra (ـِ)';

  @override
  String get kasraSound => 'Kurzer [i]-Laut';

  @override
  String get dammaLabel => 'Damma (ـُ)';

  @override
  String get dammaSound => 'Kurzer [u]-Laut';

  @override
  String get sukunLabel => 'Sukun (ـْ)';

  @override
  String get sukunSound => 'Vokalloser Konsonant';

  @override
  String get longVowelsTitle => 'Lange Vokale (Madd — Stufe 2)';

  @override
  String get longVowelsSubtitle => 'Dehnung des Lauts mit ا, ي oder و.';

  @override
  String get maddAlifLabel => 'Madd Alif';

  @override
  String get maddAlifSound => 'Langer [ā]-Laut';

  @override
  String get maddYaLabel => 'Madd Ya';

  @override
  String get maddYaSound => 'Langer [ī]-Laut';

  @override
  String get maddWawLabel => 'Madd Waw';

  @override
  String get maddWawSound => 'Langer [ū]-Laut';

  @override
  String get tanweenTitle => 'Tanween (Doppelter Endvokal)';

  @override
  String get tanweenSubtitle =>
      'Fügt am Wortende einen nasalen [n]-Laut hinzu.';

  @override
  String get fathatanLabel => 'Fathatan (ـً)';

  @override
  String get fathatanSound => '[an]-Laut';

  @override
  String get kasratanLabel => 'Kasratan (ـٍ)';

  @override
  String get kasratanSound => '[in]-Laut';

  @override
  String get dammatanLabel => 'Dammatan (ـٌ)';

  @override
  String get dammatanSound => '[un]-Laut';

  @override
  String get shaddaTitle => 'Shadda (ـّ — Verdoppelter Konsonant)';

  @override
  String get shaddaSubtitle => 'Verdoppelt die Betonung auf dem Konsonanten.';

  @override
  String get shaddaFathaLabel => 'Shadda + Fatha';

  @override
  String get shaddaFathaSound => 'Doppelt + [a]';

  @override
  String get shaddaKasraLabel => 'Shadda + Kasra';

  @override
  String get shaddaKasraSound => 'Doppelt + [i]';

  @override
  String get shaddaDammaLabel => 'Shadda + Damma';

  @override
  String get shaddaDammaSound => 'Doppelt + [u]';

  @override
  String get progressiveWordsTitle =>
      'Aufbauende Wörter (Silben → Verbundenes Wort)';

  @override
  String get allFilter => 'Alle';

  @override
  String levelLabel(int level) {
    return 'Stufe $level';
  }

  @override
  String get listenWord => 'Wort anhören';

  @override
  String get step1TapSyllables => 'Schritt 1 — Tippe auf jede Silbe:';

  @override
  String get step2AssembleWord => 'Schritt 2 — Wort zusammensetzen';

  @override
  String get freeAssemblerTitle => 'Freie Wortwerkstatt';

  @override
  String get freeAssemblerSubtitle =>
      'Wähle einen Vokal und füge Buchstaben hinzu, um das Wort zu bilden.';

  @override
  String get speakTooltip => 'Vorlesen';

  @override
  String get clearTooltip => 'Löschen';

  @override
  String get tapLettersBelowHint => 'Tippe unten auf Buchstaben';

  @override
  String get navHome => 'Start';

  @override
  String get navSurahs => 'Suren';

  @override
  String get navFavorites => 'Favoriten';

  @override
  String get navHadiths => 'Hadithe';

  @override
  String get navMore => 'Mehr';

  @override
  String get welcomeTagline => 'KORAN · REZITATIONEN · HADITHE';

  @override
  String get welcomeSubtitle => 'Höre zu. Denke nach. Lebe besser.';

  @override
  String get welcomeReminderLabel => 'TAGESERINNERUNG';

  @override
  String get welcomeQuote =>
      '«Und wahrlich, Wir haben den Koran leicht zur Ermahnung gemacht.»';

  @override
  String get welcomeQuoteSource => 'Sure Al-Qamar · 54:17';

  @override
  String get welcomeStartListening => 'Zuhören starten';

  @override
  String get homeResumeTitle => 'Weitermachen';

  @override
  String get homeNextTitle => 'Als Nächstes hören';

  @override
  String get homeGreeting => 'As-salamu alaykum';

  @override
  String get changeLanguageTooltip => 'Sprache ändern';

  @override
  String get homeSearchHint => 'Sure oder Nummer suchen...';

  @override
  String get statusNowPlaying => 'LÄUFT GERADE';

  @override
  String get statusDiscover => 'ENTDECKEN';

  @override
  String surahNumberLabel(String number) {
    return 'Sure $number';
  }

  @override
  String get openPlayer => 'Player öffnen';

  @override
  String get listen => 'Anhören';

  @override
  String get memorizeTitle => 'Auswendig';

  @override
  String get memorizeSubtitleShort => 'Hifz, Ausblenden & Quiz';

  @override
  String get tafsirTitleShort => 'Tafsir';

  @override
  String get tafsirSubtitleShort => 'FR, Arabisch & Englisch';

  @override
  String get recitersTitle => 'Rezitatoren';

  @override
  String voicesAvailableCount(int count) {
    return '$count Stimmen verfügbar';
  }

  @override
  String get offlineTitle => 'Offline';

  @override
  String get savedSurahsSubtitle => 'Gespeicherte Suren';

  @override
  String get learnArabicAlphabetTitle => 'Arabisches Alphabet lernen';

  @override
  String get learnArabicAlphabetSubtitle =>
      '28 Buchstaben, 4 Positionen, Vokale & Verbindung';

  @override
  String get verseOfDayLabel => 'VERS DES TAGES';

  @override
  String get verseOfDayQuote =>
      '«Wahrlich, im Gedenken Allahs finden die Herzen Ruhe.»';

  @override
  String get verseOfDaySource => 'Sure Ar-Ra\'d · 13:28';

  @override
  String get seeAll => 'Alle ansehen';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeSystem => 'System';

  @override
  String get moreAppSubtitle => 'Audio-Koran & Hadithe';

  @override
  String get moreSectionLibrary => 'Bibliothek & Einstellungen';

  @override
  String get moreMemorizationTitle => 'Auswendiglernen & Hifz';

  @override
  String get moreMemorizationSubtitle =>
      'Verteilte Wiederholung, Ausblenden & Quiz';

  @override
  String get moreTafsirTitle => 'Tafsir der Suren & Verse';

  @override
  String get moreTafsirSubtitle =>
      'Französisch (Al-Mukhtasar), Arabisch & Englisch';

  @override
  String get moreLearnArabicTitle => 'Arabisch lesen lernen';

  @override
  String get chooseVoice => 'Stimme wählen';

  @override
  String get moreOfflineDownloadsTitle => 'Offline-Downloads';

  @override
  String get moreOfflineDownloadsSubtitle => 'Gespeicherte Suren verwalten';

  @override
  String get appearanceTitle => 'Erscheinungsbild';

  @override
  String get languageTitle => 'Sprache';

  @override
  String get notificationsTitle => 'Benachrichtigungen';

  @override
  String get notificationsSubtitle => 'Hinweise verwalten';

  @override
  String get aboutSectionTitle => 'Über';

  @override
  String get aboutRatilni => 'Über Ratilni';

  @override
  String get privacyPolicy => 'Datenschutzrichtlinie';

  @override
  String get rateApp => 'App bewerten';

  @override
  String get chooseLanguageTitle => 'Sprache wählen';

  @override
  String get makkiTab => 'Mekkanisch';

  @override
  String get madaniTab => 'Medinensisch';

  @override
  String get searchSurahHint => 'Name oder Nummer der Sure';

  @override
  String get noSurahFound => 'Keine Sure gefunden';

  @override
  String get tryAnotherSearch =>
      'Versuche einen anderen Namen oder eine andere Nummer.';

  @override
  String get myFavoritesTitle => 'Meine Favoriten';

  @override
  String surahsCountTab(int count) {
    return 'Suren ($count)';
  }

  @override
  String recitersCountTab(int count) {
    return 'Rezitatoren ($count)';
  }

  @override
  String get noFavoriteSurahTitle => 'Keine favorisierte Sure';

  @override
  String get noFavoriteSurahSubtitle =>
      'Tippe im Player auf das Herz, um deine Lieblingssuren hier zu finden.';

  @override
  String savedSurahsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gespeicherte Suren',
      one: '1 gespeicherte Sure',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteReciterTitle => 'Kein favorisierter Rezitator';

  @override
  String get noFavoriteReciterSubtitle =>
      'Tippe auf das Herz eines Rezitators, um ihn hier schnell zu finden.';

  @override
  String reciterSelectedSnack(String name) {
    return '$name ausgewählt';
  }

  @override
  String get makkiLabel => 'Mekkanisch';

  @override
  String get madaniLabel => 'Medinensisch';

  @override
  String pageShort(int page) {
    return 'S.$page';
  }

  @override
  String get deleteDownloadTitle => 'Download löschen?';

  @override
  String deleteDownloadMessage(String surah, String reciter) {
    return '$surah ($reciter) wird offline nicht mehr verfügbar sein.';
  }

  @override
  String get cancel => 'Abbrechen';

  @override
  String get delete => 'Löschen';

  @override
  String downloadDeletedSnack(String surah) {
    return '$surah gelöscht.';
  }

  @override
  String get noDownloadsTitle => 'Keine heruntergeladene Sure';

  @override
  String get noDownloadsSubtitle =>
      'Lade Suren im Player herunter, um sie offline zu hören.';

  @override
  String get searchReciterHint => 'Rezitator suchen';

  @override
  String get surahFilterLabel => 'Sure';

  @override
  String get rewayaFilterLabel => 'Lesart';

  @override
  String get noReciterFound => 'Kein Rezitator gefunden';

  @override
  String get clearFilters => 'Filter löschen';

  @override
  String get chooseSurahTitle => 'Sure wählen';

  @override
  String get chooseRewayaTitle => 'Lesart (Rewaya) wählen';

  @override
  String get noFilterItemsAvailable =>
      'Keine Elemente für diesen Filter verfügbar.';

  @override
  String get alreadyDownloadedSnack => 'Bereits heruntergeladen!';

  @override
  String get downloadCompleteSnack => 'Download abgeschlossen!';

  @override
  String get downloadErrorSnack => 'Download-Fehler';

  @override
  String get nowPlayingLabel => 'Läuft gerade';

  @override
  String get selectSurahPlaceholder => 'Sure auswählen';

  @override
  String get textModeLabel => 'Text';

  @override
  String get coverModeLabel => 'Cover';

  @override
  String get noSurahPlaceholder => 'Keine Sure';

  @override
  String get selectReciterPlaceholder => 'Rezitator auswählen';

  @override
  String speedLabel(String speed) {
    return 'Tempo ${speed}x';
  }

  @override
  String get timerLabel => 'Timer';

  @override
  String get timerFeatureName => 'Der Timer';

  @override
  String get translationLabel => 'Übersetzung';

  @override
  String comingSoonMessage(String feature) {
    return '$feature wird bald verfügbar sein.';
  }

  @override
  String get downloadLabel => 'Herunterladen';

  @override
  String get downloadedLabel => 'Heruntergeladen';

  @override
  String get textAndTranslationTitle => 'Text und Übersetzung';

  @override
  String get textsUnavailable => 'Texte nicht verfügbar';

  @override
  String verseNumberLabel(int num) {
    return 'Vers $num';
  }

  @override
  String get tafsirAlMukhtasarHeader => 'TAFSIR · AL-MUKHTASAR';

  @override
  String get arabicLangLabel => 'Arabisch';

  @override
  String get phoneticLangLabel => 'Phonetik';

  @override
  String get frenchLangLabel => 'Französisch';

  @override
  String verseOfTotal(int current, int total) {
    return 'Vers $current von $total';
  }

  @override
  String get letterDetailPositionsTitle => 'Die 4 Positionen im Wort';

  @override
  String get shortVowelsShortTitle => 'Kurze Vokale (Harakat)';

  @override
  String get longVowelsShortTitle => 'Lange Vokale (Madd)';

  @override
  String get shaddaShortTitle => 'Shadda (Verdoppelter Konsonant)';

  @override
  String letterIndexOfTotal(int id, int total) {
    return 'Buchstabe $id / $total';
  }

  @override
  String phoneticSoundLabel(String phonetic) {
    return 'Laut: [$phonetic]';
  }

  @override
  String get nonConnectorLetterNote =>
      'Nicht verbindender Buchstabe: verbindet sich nie mit dem folgenden Buchstaben.';

  @override
  String get posIsolatedLabel => 'Isoliert';

  @override
  String get posIsolatedHint => 'Allein';

  @override
  String get posInitialLabel => 'Anfang';

  @override
  String get posInitialHint => 'Start';

  @override
  String get posMedialLabel => 'Mitte';

  @override
  String get posMedialHint => 'Mitte';

  @override
  String get posFinalLabel => 'Ende';

  @override
  String get posFinalHint => 'Ende';

  @override
  String get previousLabel => 'Zurück';

  @override
  String get nextLabel => 'Weiter';

  @override
  String get hadithsLoadError => 'Fehler beim Laden der Hadithe.';

  @override
  String get hadithsSearchError => 'Keine Ergebnisse oder Verbindungsfehler.';

  @override
  String get searchHadithHint => 'Thema suchen (z. B. Fasten...)';

  @override
  String get noHadithFound => 'Kein Hadith gefunden.';

  @override
  String get copyHadithTooltip => 'Hadith kopieren';

  @override
  String get hadithCopiedSnack => 'Hadith kopiert';

  @override
  String get explanationLabel => 'Erklärung';

  @override
  String get tafsirLoadError =>
      'Tafsir für diese Sure konnte nicht geladen werden.';

  @override
  String get tafsirEditionLoadError =>
      'Diese Tafsir-Ausgabe konnte nicht geladen werden.';

  @override
  String get englishLangLabel => 'Englisch';

  @override
  String get searchSurahEllipsis => 'Sure suchen...';

  @override
  String get verseSearchHint => 'Vers-Nr. oder Stichwort...';

  @override
  String get retryLabel => 'Erneut versuchen';

  @override
  String get noMatchingVerse => 'Kein passender Vers.';

  @override
  String get tafsirUnavailableForVerse =>
      'Tafsir für diesen Vers nicht verfügbar.';

  @override
  String get copyTooltip => 'Kopieren';

  @override
  String get verseAndTafsirCopiedSnack => 'Vers und Tafsir kopiert';

  @override
  String get tafsirCapsHeader => 'TAFSIR';

  @override
  String get hifzTabMemorize => 'Lernen';

  @override
  String get hifzTabQuiz => 'Quiz';

  @override
  String get hifzTabReviews => 'Wiederholung';

  @override
  String get versesLoadError =>
      'Verse konnten nicht geladen werden. Prüfe deine Verbindung.';

  @override
  String get hifzScreenTitle => 'Auswendiglernen';

  @override
  String get verseAudioError => 'Vers-Audio konnte nicht abgespielt werden.';

  @override
  String memorizedProgressCount(int mem, int total) {
    return '$mem / $total Verse gelernt';
  }

  @override
  String pagesRangeLabel(String start, String end) {
    return 'Seiten $start–$end';
  }

  @override
  String revelationOrderLabel(String order) {
    return 'Offb. Nr.$order';
  }

  @override
  String get maskVisible => 'Sichtbar';

  @override
  String get maskHints => 'Hinweise';

  @override
  String get maskHidden => 'Verdeckt';

  @override
  String get simpleArabicLabel => 'Einfach';

  @override
  String get translationLangTooltip => 'Übersetzungssprache';

  @override
  String get hideTranslation => 'Übersetzung ausblenden';

  @override
  String get showTranslation => 'Übersetzung anzeigen';

  @override
  String verseIndexOfTotal(int current, int total) {
    return 'Vers $current / $total';
  }

  @override
  String get sajdahObligatory => 'Pflicht-Sajdah';

  @override
  String get sajdahRecommended => 'Empfohlene Sajdah';

  @override
  String get hideTafsir => 'Tafsir ausblenden';

  @override
  String showTafsirCount(int count) {
    return 'Tafsir anzeigen ($count)';
  }

  @override
  String get pauseLabel => 'Pause';

  @override
  String repeatProgress(int count, int target) {
    return 'Wiederholen $count/$target';
  }

  @override
  String get scheduledReview12h => 'Zur Wiederholung geplant (12h)';

  @override
  String get needsReviewLabel => 'Wiederholen';

  @override
  String get reviewedLabel => 'Wiederholt';

  @override
  String get memorizedLabel => 'Gelernt';

  @override
  String get quizMinVersesMsg =>
      'Wähle eine Sure mit mindestens 4 Versen für das Quiz.';

  @override
  String quizScoreLabel(int score, int total) {
    return 'Punkte: $score / $total';
  }

  @override
  String get anotherQuestionLabel => 'Andere Frage';

  @override
  String get quizPromptNextVerse => 'WAS IST DER NÄCHSTE VERS?';

  @override
  String get quizPromptTranslation => 'WELCHE ÜBERSETZUNG PASST?';

  @override
  String get nextQuestionLabel => 'Nächste Frage';

  @override
  String get randomVerseTitle => 'Zufälliger Vers (Jaloot)';

  @override
  String get drawVerseLabel => 'Vers ziehen';

  @override
  String get memorizedVersesStat => 'Gelernte Verse';

  @override
  String get toReviewTodayStat => 'Heute zu wiederholen';

  @override
  String get reviewsEmptyHint =>
      'Markiere Verse im Tab Lernen als «Gelernt», um verteilte Wiederholung zu aktivieren.';

  @override
  String get toReviewNowHeader => 'JETZT WIEDERHOLEN';

  @override
  String get memorizedVersesHeader => 'GELERNTE VERSE';

  @override
  String surahVerseLabel(String surah, int verse) {
    return '$surah · Vers $verse';
  }

  @override
  String get reviewDueLabel => 'Wiederholung fällig';

  @override
  String srsLevelLabel(int level) {
    return 'SRS-Stufe $level';
  }
}
