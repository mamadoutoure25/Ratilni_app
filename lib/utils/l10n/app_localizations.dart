import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_bs.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ug.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('bs'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fr'),
    Locale('ru'),
    Locale('th'),
    Locale('tr'),
    Locale('ug'),
    Locale('ur'),
    Locale('zh'),
  ];

  /// No description provided for @letters.
  ///
  /// In en, this message translates to:
  /// **'28 letters, vowels, and joining'**
  String get letters;

  /// No description provided for @slow.
  ///
  /// In en, this message translates to:
  /// **'Slow'**
  String get slow;

  /// No description provided for @normal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get normal;

  /// No description provided for @alphabet.
  ///
  /// In en, this message translates to:
  /// **'alphabet'**
  String get alphabet;

  /// No description provided for @vowels.
  ///
  /// In en, this message translates to:
  /// **'vowels'**
  String get vowels;

  /// No description provided for @assembly.
  ///
  /// In en, this message translates to:
  /// **'assembly'**
  String get assembly;

  /// No description provided for @allLetters.
  ///
  /// In en, this message translates to:
  /// **'All (28)'**
  String get allLetters;

  /// No description provided for @nonConnectors.
  ///
  /// In en, this message translates to:
  /// **'Non-joining (6)'**
  String get nonConnectors;

  /// No description provided for @nonConnectingLettersRule.
  ///
  /// In en, this message translates to:
  /// **'These 6 letters (ا, د, ذ, ر, ز, و) never connect to the following letter.'**
  String get nonConnectingLettersRule;

  /// No description provided for @tapLetterHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a letter to see its 4 forms, its vowels, and listen to it.'**
  String get tapLetterHint;

  /// No description provided for @chooseLetterVowelsPrompt.
  ///
  /// In en, this message translates to:
  /// **'Choose a letter to test all its vowels:'**
  String get chooseLetterVowelsPrompt;

  /// No description provided for @learnToRead.
  ///
  /// In en, this message translates to:
  /// **'Learn to read'**
  String get learnToRead;

  /// No description provided for @shortVowelsTitle.
  ///
  /// In en, this message translates to:
  /// **'Short vowels (Harakat / التشكيل)'**
  String get shortVowelsTitle;

  /// No description provided for @shortVowelsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Combining marks placed above or below.'**
  String get shortVowelsSubtitle;

  /// No description provided for @fathaLabel.
  ///
  /// In en, this message translates to:
  /// **'Fatha (ـَ)'**
  String get fathaLabel;

  /// No description provided for @fathaSound.
  ///
  /// In en, this message translates to:
  /// **'Short [a] sound'**
  String get fathaSound;

  /// No description provided for @kasraLabel.
  ///
  /// In en, this message translates to:
  /// **'Kasra (ـِ)'**
  String get kasraLabel;

  /// No description provided for @kasraSound.
  ///
  /// In en, this message translates to:
  /// **'Short [i] sound'**
  String get kasraSound;

  /// No description provided for @dammaLabel.
  ///
  /// In en, this message translates to:
  /// **'Damma (ـُ)'**
  String get dammaLabel;

  /// No description provided for @dammaSound.
  ///
  /// In en, this message translates to:
  /// **'Short [u] sound'**
  String get dammaSound;

  /// No description provided for @sukunLabel.
  ///
  /// In en, this message translates to:
  /// **'Sukun (ـْ)'**
  String get sukunLabel;

  /// No description provided for @sukunSound.
  ///
  /// In en, this message translates to:
  /// **'Unvoweled consonant'**
  String get sukunSound;

  /// No description provided for @longVowelsTitle.
  ///
  /// In en, this message translates to:
  /// **'Long vowels (Madd — Level 2)'**
  String get longVowelsTitle;

  /// No description provided for @longVowelsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Lengthening the sound with ا, ي, or و.'**
  String get longVowelsSubtitle;

  /// No description provided for @maddAlifLabel.
  ///
  /// In en, this message translates to:
  /// **'Madd Alif'**
  String get maddAlifLabel;

  /// No description provided for @maddAlifSound.
  ///
  /// In en, this message translates to:
  /// **'Long [ā] sound'**
  String get maddAlifSound;

  /// No description provided for @maddYaLabel.
  ///
  /// In en, this message translates to:
  /// **'Madd Ya'**
  String get maddYaLabel;

  /// No description provided for @maddYaSound.
  ///
  /// In en, this message translates to:
  /// **'Long [ī] sound'**
  String get maddYaSound;

  /// No description provided for @maddWawLabel.
  ///
  /// In en, this message translates to:
  /// **'Madd Waw'**
  String get maddWawLabel;

  /// No description provided for @maddWawSound.
  ///
  /// In en, this message translates to:
  /// **'Long [ū] sound'**
  String get maddWawSound;

  /// No description provided for @tanweenTitle.
  ///
  /// In en, this message translates to:
  /// **'Tanween (Double ending vowel)'**
  String get tanweenTitle;

  /// No description provided for @tanweenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adds a nasal [n] sound at the end of a word.'**
  String get tanweenSubtitle;

  /// No description provided for @fathatanLabel.
  ///
  /// In en, this message translates to:
  /// **'Fathatan (ـً)'**
  String get fathatanLabel;

  /// No description provided for @fathatanSound.
  ///
  /// In en, this message translates to:
  /// **'[an] sound'**
  String get fathatanSound;

  /// No description provided for @kasratanLabel.
  ///
  /// In en, this message translates to:
  /// **'Kasratan (ـٍ)'**
  String get kasratanLabel;

  /// No description provided for @kasratanSound.
  ///
  /// In en, this message translates to:
  /// **'[in] sound'**
  String get kasratanSound;

  /// No description provided for @dammatanLabel.
  ///
  /// In en, this message translates to:
  /// **'Dammatan (ـٌ)'**
  String get dammatanLabel;

  /// No description provided for @dammatanSound.
  ///
  /// In en, this message translates to:
  /// **'[un] sound'**
  String get dammatanSound;

  /// No description provided for @shaddaTitle.
  ///
  /// In en, this message translates to:
  /// **'Shadda (ـّ — Doubled consonant)'**
  String get shaddaTitle;

  /// No description provided for @shaddaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Doubles the emphasis on the consonant.'**
  String get shaddaSubtitle;

  /// No description provided for @shaddaFathaLabel.
  ///
  /// In en, this message translates to:
  /// **'Shadda + Fatha'**
  String get shaddaFathaLabel;

  /// No description provided for @shaddaFathaSound.
  ///
  /// In en, this message translates to:
  /// **'Double + [a]'**
  String get shaddaFathaSound;

  /// No description provided for @shaddaKasraLabel.
  ///
  /// In en, this message translates to:
  /// **'Shadda + Kasra'**
  String get shaddaKasraLabel;

  /// No description provided for @shaddaKasraSound.
  ///
  /// In en, this message translates to:
  /// **'Double + [i]'**
  String get shaddaKasraSound;

  /// No description provided for @shaddaDammaLabel.
  ///
  /// In en, this message translates to:
  /// **'Shadda + Damma'**
  String get shaddaDammaLabel;

  /// No description provided for @shaddaDammaSound.
  ///
  /// In en, this message translates to:
  /// **'Double + [u]'**
  String get shaddaDammaSound;

  /// No description provided for @progressiveWordsTitle.
  ///
  /// In en, this message translates to:
  /// **'Progressive words (Syllables → Joined word)'**
  String get progressiveWordsTitle;

  /// No description provided for @allFilter.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allFilter;

  /// No description provided for @levelLabel.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String levelLabel(int level);

  /// No description provided for @listenWord.
  ///
  /// In en, this message translates to:
  /// **'Listen to the word'**
  String get listenWord;

  /// No description provided for @step1TapSyllables.
  ///
  /// In en, this message translates to:
  /// **'Step 1 — Tap each syllable:'**
  String get step1TapSyllables;

  /// No description provided for @step2AssembleWord.
  ///
  /// In en, this message translates to:
  /// **'Step 2 — Assemble the word'**
  String get step2AssembleWord;

  /// No description provided for @freeAssemblerTitle.
  ///
  /// In en, this message translates to:
  /// **'Free assembly workshop'**
  String get freeAssemblerTitle;

  /// No description provided for @freeAssemblerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a vowel then add letters to see the word form.'**
  String get freeAssemblerSubtitle;

  /// No description provided for @speakTooltip.
  ///
  /// In en, this message translates to:
  /// **'Speak'**
  String get speakTooltip;

  /// No description provided for @clearTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearTooltip;

  /// No description provided for @tapLettersBelowHint.
  ///
  /// In en, this message translates to:
  /// **'Tap letters below'**
  String get tapLettersBelowHint;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navSurahs.
  ///
  /// In en, this message translates to:
  /// **'Surahs'**
  String get navSurahs;

  /// No description provided for @navFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get navFavorites;

  /// No description provided for @navHadiths.
  ///
  /// In en, this message translates to:
  /// **'Hadiths'**
  String get navHadiths;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @welcomeTagline.
  ///
  /// In en, this message translates to:
  /// **'QURAN · RECITATIONS · HADITHS'**
  String get welcomeTagline;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Listen. Reflect. Live better.'**
  String get welcomeSubtitle;

  /// No description provided for @welcomeReminderLabel.
  ///
  /// In en, this message translates to:
  /// **'DAILY REMINDER'**
  String get welcomeReminderLabel;

  /// No description provided for @welcomeQuote.
  ///
  /// In en, this message translates to:
  /// **'\"And We have certainly made the Quran easy for remembrance.\"'**
  String get welcomeQuote;

  /// No description provided for @welcomeQuoteSource.
  ///
  /// In en, this message translates to:
  /// **'Surah Al-Qamar · 54:17'**
  String get welcomeQuoteSource;

  /// No description provided for @welcomeStartListening.
  ///
  /// In en, this message translates to:
  /// **'Start listening'**
  String get welcomeStartListening;

  /// No description provided for @homeResumeTitle.
  ///
  /// In en, this message translates to:
  /// **'Continue listening'**
  String get homeResumeTitle;

  /// No description provided for @homeNextTitle.
  ///
  /// In en, this message translates to:
  /// **'Listen next'**
  String get homeNextTitle;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'As-salamu alaykum'**
  String get homeGreeting;

  /// No description provided for @changeLanguageTooltip.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get changeLanguageTooltip;

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search a surah or number...'**
  String get homeSearchHint;

  /// No description provided for @statusNowPlaying.
  ///
  /// In en, this message translates to:
  /// **'NOW PLAYING'**
  String get statusNowPlaying;

  /// No description provided for @statusDiscover.
  ///
  /// In en, this message translates to:
  /// **'DISCOVER'**
  String get statusDiscover;

  /// No description provided for @surahNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Surah {number}'**
  String surahNumberLabel(String number);

  /// No description provided for @openPlayer.
  ///
  /// In en, this message translates to:
  /// **'Open player'**
  String get openPlayer;

  /// No description provided for @listen.
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get listen;

  /// No description provided for @memorizeTitle.
  ///
  /// In en, this message translates to:
  /// **'Memorize'**
  String get memorizeTitle;

  /// No description provided for @memorizeSubtitleShort.
  ///
  /// In en, this message translates to:
  /// **'Hifz, hiding & quiz'**
  String get memorizeSubtitleShort;

  /// No description provided for @tafsirTitleShort.
  ///
  /// In en, this message translates to:
  /// **'Tafsir'**
  String get tafsirTitleShort;

  /// No description provided for @tafsirSubtitleShort.
  ///
  /// In en, this message translates to:
  /// **'FR, Arabic & English'**
  String get tafsirSubtitleShort;

  /// No description provided for @recitersTitle.
  ///
  /// In en, this message translates to:
  /// **'Reciters'**
  String get recitersTitle;

  /// No description provided for @voicesAvailableCount.
  ///
  /// In en, this message translates to:
  /// **'{count} voices available'**
  String voicesAvailableCount(int count);

  /// No description provided for @offlineTitle.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offlineTitle;

  /// No description provided for @savedSurahsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Saved surahs'**
  String get savedSurahsSubtitle;

  /// No description provided for @learnArabicAlphabetTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn the Arabic alphabet'**
  String get learnArabicAlphabetTitle;

  /// No description provided for @learnArabicAlphabetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'28 letters, 4 positions, vowels & joining'**
  String get learnArabicAlphabetSubtitle;

  /// No description provided for @verseOfDayLabel.
  ///
  /// In en, this message translates to:
  /// **'VERSE OF THE DAY'**
  String get verseOfDayLabel;

  /// No description provided for @verseOfDayQuote.
  ///
  /// In en, this message translates to:
  /// **'\"Verily, in the remembrance of Allah do hearts find rest.\"'**
  String get verseOfDayQuote;

  /// No description provided for @verseOfDaySource.
  ///
  /// In en, this message translates to:
  /// **'Surah Ar-Ra\'d · 13:28'**
  String get verseOfDaySource;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @moreAppSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Audio Quran & Hadiths'**
  String get moreAppSubtitle;

  /// No description provided for @moreSectionLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library & Preferences'**
  String get moreSectionLibrary;

  /// No description provided for @moreMemorizationTitle.
  ///
  /// In en, this message translates to:
  /// **'Memorization & Hifz'**
  String get moreMemorizationTitle;

  /// No description provided for @moreMemorizationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Spaced repetition, hiding & quiz'**
  String get moreMemorizationSubtitle;

  /// No description provided for @moreTafsirTitle.
  ///
  /// In en, this message translates to:
  /// **'Surah & verse Tafsir'**
  String get moreTafsirTitle;

  /// No description provided for @moreTafsirSubtitle.
  ///
  /// In en, this message translates to:
  /// **'French (Al-Mukhtasar), Arabic & English'**
  String get moreTafsirSubtitle;

  /// No description provided for @moreLearnArabicTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn to read Arabic'**
  String get moreLearnArabicTitle;

  /// No description provided for @chooseVoice.
  ///
  /// In en, this message translates to:
  /// **'Choose a voice'**
  String get chooseVoice;

  /// No description provided for @moreOfflineDownloadsTitle.
  ///
  /// In en, this message translates to:
  /// **'Offline downloads'**
  String get moreOfflineDownloadsTitle;

  /// No description provided for @moreOfflineDownloadsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage saved surahs'**
  String get moreOfflineDownloadsSubtitle;

  /// No description provided for @appearanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceTitle;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage alerts'**
  String get notificationsSubtitle;

  /// No description provided for @aboutSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutSectionTitle;

  /// No description provided for @aboutRatilni.
  ///
  /// In en, this message translates to:
  /// **'About Ratilni'**
  String get aboutRatilni;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @rateApp.
  ///
  /// In en, this message translates to:
  /// **'Rate the app'**
  String get rateApp;

  /// No description provided for @chooseLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose language'**
  String get chooseLanguageTitle;

  /// No description provided for @makkiTab.
  ///
  /// In en, this message translates to:
  /// **'Meccan'**
  String get makkiTab;

  /// No description provided for @madaniTab.
  ///
  /// In en, this message translates to:
  /// **'Medinan'**
  String get madaniTab;

  /// No description provided for @searchSurahHint.
  ///
  /// In en, this message translates to:
  /// **'Surah name or number'**
  String get searchSurahHint;

  /// No description provided for @noSurahFound.
  ///
  /// In en, this message translates to:
  /// **'No surah found'**
  String get noSurahFound;

  /// No description provided for @tryAnotherSearch.
  ///
  /// In en, this message translates to:
  /// **'Try another name or number.'**
  String get tryAnotherSearch;

  /// No description provided for @myFavoritesTitle.
  ///
  /// In en, this message translates to:
  /// **'My favorites'**
  String get myFavoritesTitle;

  /// No description provided for @surahsCountTab.
  ///
  /// In en, this message translates to:
  /// **'Surahs ({count})'**
  String surahsCountTab(int count);

  /// No description provided for @recitersCountTab.
  ///
  /// In en, this message translates to:
  /// **'Reciters ({count})'**
  String recitersCountTab(int count);

  /// No description provided for @noFavoriteSurahTitle.
  ///
  /// In en, this message translates to:
  /// **'No favorite surah'**
  String get noFavoriteSurahTitle;

  /// No description provided for @noFavoriteSurahSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart in the player to find your favorite surahs here.'**
  String get noFavoriteSurahSubtitle;

  /// No description provided for @savedSurahsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 saved surah} other{{count} saved surahs}}'**
  String savedSurahsCount(int count);

  /// No description provided for @noFavoriteReciterTitle.
  ///
  /// In en, this message translates to:
  /// **'No favorite reciter'**
  String get noFavoriteReciterTitle;

  /// No description provided for @noFavoriteReciterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap a reciter\'s heart to quickly find them here.'**
  String get noFavoriteReciterSubtitle;

  /// No description provided for @reciterSelectedSnack.
  ///
  /// In en, this message translates to:
  /// **'{name} selected'**
  String reciterSelectedSnack(String name);

  /// No description provided for @makkiLabel.
  ///
  /// In en, this message translates to:
  /// **'Meccan'**
  String get makkiLabel;

  /// No description provided for @madaniLabel.
  ///
  /// In en, this message translates to:
  /// **'Medinan'**
  String get madaniLabel;

  /// No description provided for @pageShort.
  ///
  /// In en, this message translates to:
  /// **'p.{page}'**
  String pageShort(int page);

  /// No description provided for @deleteDownloadTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete download?'**
  String get deleteDownloadTitle;

  /// No description provided for @deleteDownloadMessage.
  ///
  /// In en, this message translates to:
  /// **'{surah} ({reciter}) will no longer be available offline.'**
  String deleteDownloadMessage(String surah, String reciter);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @downloadDeletedSnack.
  ///
  /// In en, this message translates to:
  /// **'{surah} deleted.'**
  String downloadDeletedSnack(String surah);

  /// No description provided for @noDownloadsTitle.
  ///
  /// In en, this message translates to:
  /// **'No downloaded surah'**
  String get noDownloadsTitle;

  /// No description provided for @noDownloadsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Download surahs from the player to listen offline.'**
  String get noDownloadsSubtitle;

  /// No description provided for @searchReciterHint.
  ///
  /// In en, this message translates to:
  /// **'Search a reciter'**
  String get searchReciterHint;

  /// No description provided for @surahFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Surah'**
  String get surahFilterLabel;

  /// No description provided for @rewayaFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Recitation'**
  String get rewayaFilterLabel;

  /// No description provided for @noReciterFound.
  ///
  /// In en, this message translates to:
  /// **'No reciter found'**
  String get noReciterFound;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get clearFilters;

  /// No description provided for @chooseSurahTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a surah'**
  String get chooseSurahTitle;

  /// No description provided for @chooseRewayaTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a recitation (rewaya)'**
  String get chooseRewayaTitle;

  /// No description provided for @noFilterItemsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No items available for this filter.'**
  String get noFilterItemsAvailable;

  /// No description provided for @alreadyDownloadedSnack.
  ///
  /// In en, this message translates to:
  /// **'Already downloaded!'**
  String get alreadyDownloadedSnack;

  /// No description provided for @downloadCompleteSnack.
  ///
  /// In en, this message translates to:
  /// **'Download complete!'**
  String get downloadCompleteSnack;

  /// No description provided for @downloadErrorSnack.
  ///
  /// In en, this message translates to:
  /// **'Download error'**
  String get downloadErrorSnack;

  /// No description provided for @nowPlayingLabel.
  ///
  /// In en, this message translates to:
  /// **'Now playing'**
  String get nowPlayingLabel;

  /// No description provided for @selectSurahPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Select a surah'**
  String get selectSurahPlaceholder;

  /// No description provided for @textModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get textModeLabel;

  /// No description provided for @coverModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get coverModeLabel;

  /// No description provided for @noSurahPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'No surah'**
  String get noSurahPlaceholder;

  /// No description provided for @selectReciterPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Select a reciter'**
  String get selectReciterPlaceholder;

  /// No description provided for @speedLabel.
  ///
  /// In en, this message translates to:
  /// **'Speed {speed}x'**
  String speedLabel(String speed);

  /// No description provided for @timerLabel.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get timerLabel;

  /// No description provided for @timerFeatureName.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get timerFeatureName;

  /// No description provided for @translationLabel.
  ///
  /// In en, this message translates to:
  /// **'Translation'**
  String get translationLabel;

  /// No description provided for @comingSoonMessage.
  ///
  /// In en, this message translates to:
  /// **'{feature} will be available soon.'**
  String comingSoonMessage(String feature);

  /// No description provided for @downloadLabel.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get downloadLabel;

  /// No description provided for @downloadedLabel.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get downloadedLabel;

  /// No description provided for @textAndTranslationTitle.
  ///
  /// In en, this message translates to:
  /// **'Text and translation'**
  String get textAndTranslationTitle;

  /// No description provided for @textsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Texts unavailable'**
  String get textsUnavailable;

  /// No description provided for @verseNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Verse {num}'**
  String verseNumberLabel(int num);

  /// No description provided for @tafsirAlMukhtasarHeader.
  ///
  /// In en, this message translates to:
  /// **'TAFSIR · AL-MUKHTASAR'**
  String get tafsirAlMukhtasarHeader;

  /// No description provided for @arabicLangLabel.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabicLangLabel;

  /// No description provided for @phoneticLangLabel.
  ///
  /// In en, this message translates to:
  /// **'Phonetic'**
  String get phoneticLangLabel;

  /// No description provided for @frenchLangLabel.
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get frenchLangLabel;

  /// No description provided for @verseOfTotal.
  ///
  /// In en, this message translates to:
  /// **'Verse {current} of {total}'**
  String verseOfTotal(int current, int total);

  /// No description provided for @letterDetailPositionsTitle.
  ///
  /// In en, this message translates to:
  /// **'The 4 positions in the word'**
  String get letterDetailPositionsTitle;

  /// No description provided for @shortVowelsShortTitle.
  ///
  /// In en, this message translates to:
  /// **'Short vowels (Harakat)'**
  String get shortVowelsShortTitle;

  /// No description provided for @longVowelsShortTitle.
  ///
  /// In en, this message translates to:
  /// **'Long vowels (Madd)'**
  String get longVowelsShortTitle;

  /// No description provided for @shaddaShortTitle.
  ///
  /// In en, this message translates to:
  /// **'Shadda (Doubled consonant)'**
  String get shaddaShortTitle;

  /// No description provided for @letterIndexOfTotal.
  ///
  /// In en, this message translates to:
  /// **'Letter {id} / {total}'**
  String letterIndexOfTotal(int id, int total);

  /// No description provided for @phoneticSoundLabel.
  ///
  /// In en, this message translates to:
  /// **'Sound: [{phonetic}]'**
  String phoneticSoundLabel(String phonetic);

  /// No description provided for @nonConnectorLetterNote.
  ///
  /// In en, this message translates to:
  /// **'Non-joining letter: never connects to the following letter.'**
  String get nonConnectorLetterNote;

  /// No description provided for @posIsolatedLabel.
  ///
  /// In en, this message translates to:
  /// **'Isolated'**
  String get posIsolatedLabel;

  /// No description provided for @posIsolatedHint.
  ///
  /// In en, this message translates to:
  /// **'Alone'**
  String get posIsolatedHint;

  /// No description provided for @posInitialLabel.
  ///
  /// In en, this message translates to:
  /// **'Initial'**
  String get posInitialLabel;

  /// No description provided for @posInitialHint.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get posInitialHint;

  /// No description provided for @posMedialLabel.
  ///
  /// In en, this message translates to:
  /// **'Medial'**
  String get posMedialLabel;

  /// No description provided for @posMedialHint.
  ///
  /// In en, this message translates to:
  /// **'Middle'**
  String get posMedialHint;

  /// No description provided for @posFinalLabel.
  ///
  /// In en, this message translates to:
  /// **'Final'**
  String get posFinalLabel;

  /// No description provided for @posFinalHint.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get posFinalHint;

  /// No description provided for @previousLabel.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previousLabel;

  /// No description provided for @nextLabel.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextLabel;

  /// No description provided for @hadithsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Error loading Hadiths.'**
  String get hadithsLoadError;

  /// No description provided for @hadithsSearchError.
  ///
  /// In en, this message translates to:
  /// **'No results or connection error.'**
  String get hadithsSearchError;

  /// No description provided for @searchHadithHint.
  ///
  /// In en, this message translates to:
  /// **'Search a topic (e.g. fasting...)'**
  String get searchHadithHint;

  /// No description provided for @noHadithFound.
  ///
  /// In en, this message translates to:
  /// **'No Hadith found.'**
  String get noHadithFound;

  /// No description provided for @copyHadithTooltip.
  ///
  /// In en, this message translates to:
  /// **'Copy hadith'**
  String get copyHadithTooltip;

  /// No description provided for @hadithCopiedSnack.
  ///
  /// In en, this message translates to:
  /// **'Hadith copied'**
  String get hadithCopiedSnack;

  /// No description provided for @explanationLabel.
  ///
  /// In en, this message translates to:
  /// **'Explanation'**
  String get explanationLabel;

  /// No description provided for @tafsirLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load Tafsir for this surah.'**
  String get tafsirLoadError;

  /// No description provided for @tafsirEditionLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load this Tafsir edition.'**
  String get tafsirEditionLoadError;

  /// No description provided for @englishLangLabel.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get englishLangLabel;

  /// No description provided for @searchSurahEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Search a surah...'**
  String get searchSurahEllipsis;

  /// No description provided for @verseSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Verse # or keyword...'**
  String get verseSearchHint;

  /// No description provided for @retryLabel.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retryLabel;

  /// No description provided for @noMatchingVerse.
  ///
  /// In en, this message translates to:
  /// **'No matching verse.'**
  String get noMatchingVerse;

  /// No description provided for @tafsirUnavailableForVerse.
  ///
  /// In en, this message translates to:
  /// **'Tafsir unavailable for this verse.'**
  String get tafsirUnavailableForVerse;

  /// No description provided for @copyTooltip.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copyTooltip;

  /// No description provided for @verseAndTafsirCopiedSnack.
  ///
  /// In en, this message translates to:
  /// **'Verse and Tafsir copied'**
  String get verseAndTafsirCopiedSnack;

  /// No description provided for @tafsirCapsHeader.
  ///
  /// In en, this message translates to:
  /// **'TAFSIR'**
  String get tafsirCapsHeader;

  /// No description provided for @hifzTabMemorize.
  ///
  /// In en, this message translates to:
  /// **'Memorize'**
  String get hifzTabMemorize;

  /// No description provided for @hifzTabQuiz.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get hifzTabQuiz;

  /// No description provided for @hifzTabReviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get hifzTabReviews;

  /// No description provided for @versesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load verses. Check your connection.'**
  String get versesLoadError;

  /// No description provided for @hifzScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Memorization'**
  String get hifzScreenTitle;

  /// No description provided for @verseAudioError.
  ///
  /// In en, this message translates to:
  /// **'Unable to play verse audio.'**
  String get verseAudioError;

  /// No description provided for @memorizedProgressCount.
  ///
  /// In en, this message translates to:
  /// **'{mem} / {total} verses memorized'**
  String memorizedProgressCount(int mem, int total);

  /// No description provided for @pagesRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'Pages {start}–{end}'**
  String pagesRangeLabel(String start, String end);

  /// No description provided for @revelationOrderLabel.
  ///
  /// In en, this message translates to:
  /// **'Rev. #{order}'**
  String revelationOrderLabel(String order);

  /// No description provided for @maskVisible.
  ///
  /// In en, this message translates to:
  /// **'Visible'**
  String get maskVisible;

  /// No description provided for @maskHints.
  ///
  /// In en, this message translates to:
  /// **'Hints'**
  String get maskHints;

  /// No description provided for @maskHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get maskHidden;

  /// No description provided for @simpleArabicLabel.
  ///
  /// In en, this message translates to:
  /// **'Simple'**
  String get simpleArabicLabel;

  /// No description provided for @translationLangTooltip.
  ///
  /// In en, this message translates to:
  /// **'Translation language'**
  String get translationLangTooltip;

  /// No description provided for @hideTranslation.
  ///
  /// In en, this message translates to:
  /// **'Hide translation'**
  String get hideTranslation;

  /// No description provided for @showTranslation.
  ///
  /// In en, this message translates to:
  /// **'Show translation'**
  String get showTranslation;

  /// No description provided for @verseIndexOfTotal.
  ///
  /// In en, this message translates to:
  /// **'Verse {current} / {total}'**
  String verseIndexOfTotal(int current, int total);

  /// No description provided for @sajdahObligatory.
  ///
  /// In en, this message translates to:
  /// **'Obligatory Sajdah'**
  String get sajdahObligatory;

  /// No description provided for @sajdahRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended Sajdah'**
  String get sajdahRecommended;

  /// No description provided for @hideTafsir.
  ///
  /// In en, this message translates to:
  /// **'Hide Tafsir'**
  String get hideTafsir;

  /// No description provided for @showTafsirCount.
  ///
  /// In en, this message translates to:
  /// **'Show Tafsir ({count})'**
  String showTafsirCount(int count);

  /// No description provided for @pauseLabel.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pauseLabel;

  /// No description provided for @repeatProgress.
  ///
  /// In en, this message translates to:
  /// **'Repeat {count}/{target}'**
  String repeatProgress(int count, int target);

  /// No description provided for @scheduledReview12h.
  ///
  /// In en, this message translates to:
  /// **'Scheduled for review (12h)'**
  String get scheduledReview12h;

  /// No description provided for @needsReviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get needsReviewLabel;

  /// No description provided for @reviewedLabel.
  ///
  /// In en, this message translates to:
  /// **'Reviewed'**
  String get reviewedLabel;

  /// No description provided for @memorizedLabel.
  ///
  /// In en, this message translates to:
  /// **'Memorized'**
  String get memorizedLabel;

  /// No description provided for @quizMinVersesMsg.
  ///
  /// In en, this message translates to:
  /// **'Select a surah with at least 4 verses to start the quiz.'**
  String get quizMinVersesMsg;

  /// No description provided for @quizScoreLabel.
  ///
  /// In en, this message translates to:
  /// **'Score: {score} / {total}'**
  String quizScoreLabel(int score, int total);

  /// No description provided for @anotherQuestionLabel.
  ///
  /// In en, this message translates to:
  /// **'Another question'**
  String get anotherQuestionLabel;

  /// No description provided for @quizPromptNextVerse.
  ///
  /// In en, this message translates to:
  /// **'WHAT IS THE NEXT VERSE?'**
  String get quizPromptNextVerse;

  /// No description provided for @quizPromptTranslation.
  ///
  /// In en, this message translates to:
  /// **'WHICH TRANSLATION MATCHES?'**
  String get quizPromptTranslation;

  /// No description provided for @nextQuestionLabel.
  ///
  /// In en, this message translates to:
  /// **'Next question'**
  String get nextQuestionLabel;

  /// No description provided for @randomVerseTitle.
  ///
  /// In en, this message translates to:
  /// **'Random verse (Jaloot)'**
  String get randomVerseTitle;

  /// No description provided for @drawVerseLabel.
  ///
  /// In en, this message translates to:
  /// **'Draw a verse'**
  String get drawVerseLabel;

  /// No description provided for @memorizedVersesStat.
  ///
  /// In en, this message translates to:
  /// **'Memorized verses'**
  String get memorizedVersesStat;

  /// No description provided for @toReviewTodayStat.
  ///
  /// In en, this message translates to:
  /// **'To review today'**
  String get toReviewTodayStat;

  /// No description provided for @reviewsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Mark verses as \"Memorized\" in the Memorize tab to enable spaced repetition.'**
  String get reviewsEmptyHint;

  /// No description provided for @toReviewNowHeader.
  ///
  /// In en, this message translates to:
  /// **'TO REVIEW NOW'**
  String get toReviewNowHeader;

  /// No description provided for @memorizedVersesHeader.
  ///
  /// In en, this message translates to:
  /// **'MEMORIZED VERSES'**
  String get memorizedVersesHeader;

  /// No description provided for @surahVerseLabel.
  ///
  /// In en, this message translates to:
  /// **'{surah} · Verse {verse}'**
  String surahVerseLabel(String surah, int verse);

  /// No description provided for @reviewDueLabel.
  ///
  /// In en, this message translates to:
  /// **'Review due'**
  String get reviewDueLabel;

  /// No description provided for @srsLevelLabel.
  ///
  /// In en, this message translates to:
  /// **'SRS Level {level}'**
  String srsLevelLabel(int level);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'bs',
    'de',
    'en',
    'es',
    'fa',
    'fr',
    'ru',
    'th',
    'tr',
    'ug',
    'ur',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'bs':
      return AppLocalizationsBs();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fr':
      return AppLocalizationsFr();
    case 'ru':
      return AppLocalizationsRu();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'ug':
      return AppLocalizationsUg();
    case 'ur':
      return AppLocalizationsUr();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
