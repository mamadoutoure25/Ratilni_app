// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get letters => '28 lettres, voyelles et assemblage';

  @override
  String get slow => 'Lent';

  @override
  String get normal => 'Normal';

  @override
  String get alphabet => 'Alphabet';

  @override
  String get vowels => 'Voyelles';

  @override
  String get assembly => 'Assemblage';

  @override
  String get allLetters => 'Toutes (28)';

  @override
  String get nonConnectors => 'Non-liantes (6)';

  @override
  String get nonConnectingLettersRule =>
      'Ces 6 lettres (ا, د, ذ, ر, ز, و) ne s\'attachent jamais à la lettre suivante.';

  @override
  String get tapLetterHint =>
      'Touchez une lettre pour voir ses 4 positions, ses voyelles et l\'écouter.';

  @override
  String get chooseLetterVowelsPrompt =>
      'Choisissez une lettre pour tester toutes ses voyelles :';

  @override
  String get learnToRead => 'Apprendre à lire';

  @override
  String get shortVowelsTitle => 'Voyelles courtes (Harakat / التشكيل)';

  @override
  String get shortVowelsSubtitle =>
      'Caractères combinants placés au-dessus ou en dessous.';

  @override
  String get fathaLabel => 'Fatha (ـَ)';

  @override
  String get fathaSound => 'Son [a] court';

  @override
  String get kasraLabel => 'Kasra (ـِ)';

  @override
  String get kasraSound => 'Son [i] court';

  @override
  String get dammaLabel => 'Damma (ـُ)';

  @override
  String get dammaSound => 'Son [ou] court';

  @override
  String get sukunLabel => 'Sukun (ـْ)';

  @override
  String get sukunSound => 'Consonne sèche';

  @override
  String get longVowelsTitle => 'Voyelles longues (Madd — Niveau 2)';

  @override
  String get longVowelsSubtitle => 'Allongement du son avec ا, ي ou و.';

  @override
  String get maddAlifLabel => 'Madd Alif';

  @override
  String get maddAlifSound => 'Son [ā] long';

  @override
  String get maddYaLabel => 'Madd Ya';

  @override
  String get maddYaSound => 'Son [ī] long';

  @override
  String get maddWawLabel => 'Madd Waw';

  @override
  String get maddWawSound => 'Son [ū] long';

  @override
  String get tanweenTitle => 'Tanween (Double voyelle finale)';

  @override
  String get tanweenSubtitle => 'Ajoute un son nasal [n] en fin de mot.';

  @override
  String get fathatanLabel => 'Fathatan (ـً)';

  @override
  String get fathatanSound => 'Son [an]';

  @override
  String get kasratanLabel => 'Kasratan (ـٍ)';

  @override
  String get kasratanSound => 'Son [in]';

  @override
  String get dammatanLabel => 'Dammatan (ـٌ)';

  @override
  String get dammatanSound => 'Son [oun]';

  @override
  String get shaddaTitle => 'Shadda (ـّ — Consonne doublée)';

  @override
  String get shaddaSubtitle => 'Double l\'appui sur la consonne.';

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
  String get shaddaDammaSound => 'Double + [ou]';

  @override
  String get progressiveWordsTitle =>
      'Mots progressifs (Syllabes → Mot attaché)';

  @override
  String get allFilter => 'Tous';

  @override
  String levelLabel(int level) {
    return 'Niveau $level';
  }

  @override
  String get listenWord => 'Écouter le mot';

  @override
  String get step1TapSyllables => 'Étape 1 — Touchez chaque syllabe :';

  @override
  String get step2AssembleWord => 'Étape 2 — Assembler le mot';

  @override
  String get freeAssemblerTitle => 'Atelier d\'assemblage libre';

  @override
  String get freeAssemblerSubtitle =>
      'Choisissez une voyelle puis ajoutez des lettres pour voir le mot se former.';

  @override
  String get speakTooltip => 'Lire';

  @override
  String get clearTooltip => 'Effacer';

  @override
  String get tapLettersBelowHint => 'Touchez des lettres ci-dessous';

  @override
  String get navHome => 'Accueil';

  @override
  String get navSurahs => 'Sourates';

  @override
  String get navFavorites => 'Favoris';

  @override
  String get navHadiths => 'Hadiths';

  @override
  String get navMore => 'Plus';

  @override
  String get welcomeTagline => 'CORAN · RÉCITATIONS · HADITHS';

  @override
  String get welcomeSubtitle => 'Écoute. Réfléchis. Vis mieux.';

  @override
  String get welcomeReminderLabel => 'RAPPEL DU JOUR';

  @override
  String get welcomeQuote =>
      '« Et Nous avons certes rendu le Coran facile pour le rappel. »';

  @override
  String get welcomeQuoteSource => 'Sourate Al-Qamar · 54:17';

  @override
  String get welcomeStartListening => 'Commencer l\'écoute';

  @override
  String get homeResumeTitle => 'Pour reprendre';

  @override
  String get homeNextTitle => 'À écouter ensuite';

  @override
  String get homeGreeting => 'As-salamu alaykum';

  @override
  String get changeLanguageTooltip => 'Changer de langue';

  @override
  String get homeSearchHint => 'Rechercher une sourate ou un numéro...';

  @override
  String get statusNowPlaying => 'EN LECTURE';

  @override
  String get statusDiscover => 'À DÉCOUVRIR';

  @override
  String surahNumberLabel(String number) {
    return 'Sourate $number';
  }

  @override
  String get openPlayer => 'Ouvrir le lecteur';

  @override
  String get listen => 'Écouter';

  @override
  String get memorizeTitle => 'Mémoriser';

  @override
  String get memorizeSubtitleShort => 'Hifz, masquage & quiz';

  @override
  String get tafsirTitleShort => 'Tafsir';

  @override
  String get tafsirSubtitleShort => 'FR, Arabe & Anglais';

  @override
  String get recitersTitle => 'Récitateurs';

  @override
  String voicesAvailableCount(int count) {
    return '$count voix disponibles';
  }

  @override
  String get offlineTitle => 'Hors-ligne';

  @override
  String get savedSurahsSubtitle => 'Sourates sauvegardées';

  @override
  String get learnArabicAlphabetTitle => 'Apprendre l\'alphabet arabe';

  @override
  String get learnArabicAlphabetSubtitle =>
      '28 lettres, 4 positions, voyelles & assemblage';

  @override
  String get verseOfDayLabel => 'VERSET DU JOUR';

  @override
  String get verseOfDayQuote =>
      '« Et en vérité, dans le rappel d\'Allah, les cœurs trouvent la sérénité. »';

  @override
  String get verseOfDaySource => 'Sourate Ar-Ra\'d · 13:28';

  @override
  String get seeAll => 'Voir tout';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeSystem => 'Système';

  @override
  String get moreAppSubtitle => 'Coran Audio & Hadiths';

  @override
  String get moreSectionLibrary => 'Bibliothèque & Préférences';

  @override
  String get moreMemorizationTitle => 'Mémorisation & Hifz';

  @override
  String get moreMemorizationSubtitle => 'Répétition espacée, masquage & quiz';

  @override
  String get moreTafsirTitle => 'Tafsir des sourates & versets';

  @override
  String get moreTafsirSubtitle => 'Français (Al-Mukhtasar), Arabe & Anglais';

  @override
  String get moreLearnArabicTitle => 'Apprendre à lire l\'arabe';

  @override
  String get chooseVoice => 'Choisir une voix';

  @override
  String get moreOfflineDownloadsTitle => 'Téléchargements hors-ligne';

  @override
  String get moreOfflineDownloadsSubtitle => 'Gérer les sourates sauvegardées';

  @override
  String get appearanceTitle => 'Apparence';

  @override
  String get languageTitle => 'Langue';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsSubtitle => 'Gérer les alertes';

  @override
  String get aboutSectionTitle => 'À propos';

  @override
  String get aboutRatilni => 'À propos de Ratilni';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get rateApp => 'Évaluer l\'application';

  @override
  String get chooseLanguageTitle => 'Choisir la langue';

  @override
  String get makkiTab => 'Mekkoises';

  @override
  String get madaniTab => 'Médinoises';

  @override
  String get searchSurahHint => 'Nom ou numéro de sourate';

  @override
  String get noSurahFound => 'Aucune sourate trouvée';

  @override
  String get tryAnotherSearch => 'Essayez un autre nom ou un autre numéro.';

  @override
  String get myFavoritesTitle => 'Mes favoris';

  @override
  String surahsCountTab(int count) {
    return 'Sourates ($count)';
  }

  @override
  String recitersCountTab(int count) {
    return 'Récitateurs ($count)';
  }

  @override
  String get noFavoriteSurahTitle => 'Aucune sourate en favori';

  @override
  String get noFavoriteSurahSubtitle =>
      'Appuyez sur le cœur dans le lecteur pour retrouver ici vos sourates préférées.';

  @override
  String savedSurahsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sourates enregistrées',
      one: '1 sourate enregistrée',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteReciterTitle => 'Aucun récitateur en favori';

  @override
  String get noFavoriteReciterSubtitle =>
      'Appuyez sur le cœur d\'un récitateur pour le retrouver rapidement ici.';

  @override
  String reciterSelectedSnack(String name) {
    return '$name sélectionné';
  }

  @override
  String get makkiLabel => 'Mekkoise';

  @override
  String get madaniLabel => 'Médinoise';

  @override
  String pageShort(int page) {
    return 'p.$page';
  }

  @override
  String get deleteDownloadTitle => 'Supprimer le téléchargement ?';

  @override
  String deleteDownloadMessage(String surah, String reciter) {
    return '$surah ($reciter) ne sera plus disponible hors ligne.';
  }

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String downloadDeletedSnack(String surah) {
    return '$surah supprimée.';
  }

  @override
  String get noDownloadsTitle => 'Aucune sourate téléchargée';

  @override
  String get noDownloadsSubtitle =>
      'Téléchargez des sourates depuis le lecteur pour les écouter sans connexion.';

  @override
  String get searchReciterHint => 'Rechercher un récitateur';

  @override
  String get surahFilterLabel => 'Sourate';

  @override
  String get rewayaFilterLabel => 'Lecture';

  @override
  String get noReciterFound => 'Aucun récitateur trouvé';

  @override
  String get clearFilters => 'Effacer les filtres';

  @override
  String get chooseSurahTitle => 'Choisir une sourate';

  @override
  String get chooseRewayaTitle => 'Choisir une lecture (rewaya)';

  @override
  String get noFilterItemsAvailable =>
      'Aucun élément disponible pour ce filtre.';

  @override
  String get alreadyDownloadedSnack => 'Déjà téléchargé !';

  @override
  String get downloadCompleteSnack => 'Téléchargement terminé !';

  @override
  String get downloadErrorSnack => 'Erreur de téléchargement';

  @override
  String get nowPlayingLabel => 'En lecture';

  @override
  String get selectSurahPlaceholder => 'Sélectionnez une sourate';

  @override
  String get textModeLabel => 'Texte';

  @override
  String get coverModeLabel => 'Pochette';

  @override
  String get noSurahPlaceholder => 'Aucune sourate';

  @override
  String get selectReciterPlaceholder => 'Sélectionnez un récitateur';

  @override
  String speedLabel(String speed) {
    return 'Vitesse ${speed}x';
  }

  @override
  String get timerLabel => 'Minuterie';

  @override
  String get timerFeatureName => 'La minuterie';

  @override
  String get translationLabel => 'Traduction';

  @override
  String comingSoonMessage(String feature) {
    return '$feature sera disponible prochainement.';
  }

  @override
  String get downloadLabel => 'Télécharger';

  @override
  String get downloadedLabel => 'Téléchargé';

  @override
  String get textAndTranslationTitle => 'Texte et traduction';

  @override
  String get textsUnavailable => 'Textes non disponibles';

  @override
  String verseNumberLabel(int num) {
    return 'Verset $num';
  }

  @override
  String get tafsirAlMukhtasarHeader => 'TAFSIR · AL-MUKHTASAR';

  @override
  String get arabicLangLabel => 'Arabe';

  @override
  String get phoneticLangLabel => 'Phonétique';

  @override
  String get frenchLangLabel => 'Français';

  @override
  String verseOfTotal(int current, int total) {
    return 'Verset $current sur $total';
  }

  @override
  String get letterDetailPositionsTitle => 'Les 4 positions dans le mot';

  @override
  String get shortVowelsShortTitle => 'Voyelles courtes (Harakat)';

  @override
  String get longVowelsShortTitle => 'Voyelles longues (Madd)';

  @override
  String get shaddaShortTitle => 'Shadda (Consonne doublée)';

  @override
  String letterIndexOfTotal(int id, int total) {
    return 'Lettre $id / $total';
  }

  @override
  String phoneticSoundLabel(String phonetic) {
    return 'Son : [$phonetic]';
  }

  @override
  String get nonConnectorLetterNote =>
      'Lettre non-liante : ne s\'attache jamais à la lettre suivante.';

  @override
  String get posIsolatedLabel => 'Isolée';

  @override
  String get posIsolatedHint => 'Seule';

  @override
  String get posInitialLabel => 'Initiale';

  @override
  String get posInitialHint => 'Début';

  @override
  String get posMedialLabel => 'Médiane';

  @override
  String get posMedialHint => 'Milieu';

  @override
  String get posFinalLabel => 'Finale';

  @override
  String get posFinalHint => 'Fin';

  @override
  String get previousLabel => 'Précédente';

  @override
  String get nextLabel => 'Suivante';

  @override
  String get hadithsLoadError => 'Erreur lors du chargement des Hadiths.';

  @override
  String get hadithsSearchError => 'Aucun résultat ou erreur de connexion.';

  @override
  String get searchHadithHint => 'Rechercher un thème (ex: jeûne...)';

  @override
  String get noHadithFound => 'Aucun Hadith trouvé.';

  @override
  String get copyHadithTooltip => 'Copier le hadith';

  @override
  String get hadithCopiedSnack => 'Hadith copié';

  @override
  String get explanationLabel => 'Explication';

  @override
  String get tafsirLoadError =>
      'Impossible de charger le Tafsir pour cette sourate.';

  @override
  String get tafsirEditionLoadError =>
      'Impossible de charger cette édition de Tafsir.';

  @override
  String get englishLangLabel => 'Anglais';

  @override
  String get searchSurahEllipsis => 'Rechercher une sourate...';

  @override
  String get verseSearchHint => 'N° de verset ou mot-clé...';

  @override
  String get retryLabel => 'Réessayer';

  @override
  String get noMatchingVerse => 'Aucun verset correspondant.';

  @override
  String get tafsirUnavailableForVerse =>
      'Tafsir non disponible pour ce verset.';

  @override
  String get copyTooltip => 'Copier';

  @override
  String get verseAndTafsirCopiedSnack => 'Verset et Tafsir copiés';

  @override
  String get tafsirCapsHeader => 'TAFSIR';

  @override
  String get hifzTabMemorize => 'Mémoriser';

  @override
  String get hifzTabQuiz => 'Quiz';

  @override
  String get hifzTabReviews => 'Révisions';

  @override
  String get versesLoadError =>
      'Impossible de charger les versets. Vérifiez votre connexion.';

  @override
  String get hifzScreenTitle => 'Mémorisation';

  @override
  String get verseAudioError => 'Impossible de lire l\'audio du verset.';

  @override
  String memorizedProgressCount(int mem, int total) {
    return '$mem / $total versets mémorisés';
  }

  @override
  String pagesRangeLabel(String start, String end) {
    return 'Pages $start–$end';
  }

  @override
  String revelationOrderLabel(String order) {
    return 'Rév. n°$order';
  }

  @override
  String get maskVisible => 'Visible';

  @override
  String get maskHints => 'Indices';

  @override
  String get maskHidden => 'Masqué';

  @override
  String get simpleArabicLabel => 'Simple';

  @override
  String get translationLangTooltip => 'Langue de traduction';

  @override
  String get hideTranslation => 'Masquer traduction';

  @override
  String get showTranslation => 'Afficher traduction';

  @override
  String verseIndexOfTotal(int current, int total) {
    return 'Verset $current / $total';
  }

  @override
  String get sajdahObligatory => 'Sajdah obligatoire';

  @override
  String get sajdahRecommended => 'Sajdah recommandée';

  @override
  String get hideTafsir => 'Masquer le Tafsir';

  @override
  String showTafsirCount(int count) {
    return 'Voir le Tafsir ($count)';
  }

  @override
  String get pauseLabel => 'Pause';

  @override
  String repeatProgress(int count, int target) {
    return 'Répéter $count/$target';
  }

  @override
  String get scheduledReview12h => 'Planifié pour révision (12h)';

  @override
  String get needsReviewLabel => 'À revoir';

  @override
  String get reviewedLabel => 'Révisé';

  @override
  String get memorizedLabel => 'Mémorisé';

  @override
  String get quizMinVersesMsg =>
      'Sélectionnez une sourate avec au moins 4 versets pour lancer le quiz.';

  @override
  String quizScoreLabel(int score, int total) {
    return 'Score : $score / $total';
  }

  @override
  String get anotherQuestionLabel => 'Autre question';

  @override
  String get quizPromptNextVerse => 'QUEL EST LE VERSET SUIVANT ?';

  @override
  String get quizPromptTranslation => 'QUELLE TRADUCTION CORRESPOND ?';

  @override
  String get nextQuestionLabel => 'Question suivante';

  @override
  String get randomVerseTitle => 'Verset aléatoire (Jaloot)';

  @override
  String get drawVerseLabel => 'Tirer un verset';

  @override
  String get memorizedVersesStat => 'Versets mémorisés';

  @override
  String get toReviewTodayStat => 'À réviser aujourd\'hui';

  @override
  String get reviewsEmptyHint =>
      'Marquez des versets comme « Mémorisé » dans l\'onglet Mémoriser pour activer la répétition espacée.';

  @override
  String get toReviewNowHeader => 'À RÉVISER MAINTENANT';

  @override
  String get memorizedVersesHeader => 'VERSIONS MÉMORISÉES';

  @override
  String surahVerseLabel(String surah, int verse) {
    return '$surah · Verset $verse';
  }

  @override
  String get reviewDueLabel => 'Révision due';

  @override
  String srsLevelLabel(int level) {
    return 'Niveau SRS $level';
  }
}
