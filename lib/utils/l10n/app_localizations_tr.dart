// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get letters => '28 harf, harekeler ve birleştirme';

  @override
  String get slow => 'Yavaş';

  @override
  String get normal => 'Normal';

  @override
  String get alphabet => 'Alfabe';

  @override
  String get vowels => 'Harekeler';

  @override
  String get assembly => 'Birleştirme';

  @override
  String get allLetters => 'Tümü (28)';

  @override
  String get nonConnectors => 'Bitişmeyenler (6)';

  @override
  String get nonConnectingLettersRule =>
      'Bu 6 harf (ا, د, ذ, ر, ز, و) kendisinden sonraki harfle asla bitişmez.';

  @override
  String get tapLetterHint =>
      '4 şeklini, harekelerini görmek ve dinlemek için bir harfe dokunun.';

  @override
  String get chooseLetterVowelsPrompt =>
      'Tüm harekelerini denemek için bir harf seçin:';

  @override
  String get learnToRead => 'Okumayı öğren';

  @override
  String get shortVowelsTitle => 'Kısa harekeler (Harakat / التشكيل)';

  @override
  String get shortVowelsSubtitle =>
      'Harfin üstüne veya altına konulan işaretler.';

  @override
  String get fathaLabel => 'Fetha (ـَ)';

  @override
  String get fathaSound => 'Kısa [a/e] sesi';

  @override
  String get kasraLabel => 'Kesra (ـِ)';

  @override
  String get kasraSound => 'Kısa [i] sesi';

  @override
  String get dammaLabel => 'Damme (ـُ)';

  @override
  String get dammaSound => 'Kısa [u] sesi';

  @override
  String get sukunLabel => 'Sükûn (ـْ)';

  @override
  String get sukunSound => 'Harekesiz ünsüz';

  @override
  String get longVowelsTitle => 'Uzun ünlüler (Med — Seviye 2)';

  @override
  String get longVowelsSubtitle => 'ا, ي veya و ile sesin uzatılması.';

  @override
  String get maddAlifLabel => 'Med Elif';

  @override
  String get maddAlifSound => 'Uzun [ā] sesi';

  @override
  String get maddYaLabel => 'Med Ya';

  @override
  String get maddYaSound => 'Uzun [ī] sesi';

  @override
  String get maddWawLabel => 'Med Vav';

  @override
  String get maddWawSound => 'Uzun [ū] sesi';

  @override
  String get tanweenTitle => 'Tenvin (Çift son hareke)';

  @override
  String get tanweenSubtitle => 'Kelime sonuna genizsi [n] sesi ekler.';

  @override
  String get fathatanLabel => 'Fetheteyn (ـً)';

  @override
  String get fathatanSound => '[en/an] sesi';

  @override
  String get kasratanLabel => 'Kesrateyn (ـٍ)';

  @override
  String get kasratanSound => '[in] sesi';

  @override
  String get dammatanLabel => 'Dammeteyn (ـٌ)';

  @override
  String get dammatanSound => '[un] sesi';

  @override
  String get shaddaTitle => 'Şedde (ـّ — Çift ünsüz)';

  @override
  String get shaddaSubtitle => 'Ünsüz üzerindeki vurguyu iki katına çıkarır.';

  @override
  String get shaddaFathaLabel => 'Şedde + Fetha';

  @override
  String get shaddaFathaSound => 'Çift + [a]';

  @override
  String get shaddaKasraLabel => 'Şedde + Kesra';

  @override
  String get shaddaKasraSound => 'Çift + [i]';

  @override
  String get shaddaDammaLabel => 'Şedde + Damme';

  @override
  String get shaddaDammaSound => 'Çift + [u]';

  @override
  String get progressiveWordsTitle =>
      'Aşamalı kelimeler (Heceler → Bitişik kelime)';

  @override
  String get allFilter => 'Tümü';

  @override
  String levelLabel(int level) {
    return 'Seviye $level';
  }

  @override
  String get listenWord => 'Kelimeyi dinle';

  @override
  String get step1TapSyllables => 'Adım 1 — Her heceye dokunun:';

  @override
  String get step2AssembleWord => 'Adım 2 — Kelimeyi birleştir';

  @override
  String get freeAssemblerTitle => 'Serbest birleştirme atölyesi';

  @override
  String get freeAssemblerSubtitle =>
      'Kelimenin oluşumunu görmek için bir hareke seçip harf ekleyin.';

  @override
  String get speakTooltip => 'Seslendir';

  @override
  String get clearTooltip => 'Temizle';

  @override
  String get tapLettersBelowHint => 'Aşağıdaki harflere dokunun';

  @override
  String get navHome => 'Ana Sayfa';

  @override
  String get navSurahs => 'Sureler';

  @override
  String get navFavorites => 'Favoriler';

  @override
  String get navHadiths => 'Hadisler';

  @override
  String get navMore => 'Diğer';

  @override
  String get welcomeTagline => 'KUR\'AN · TİLAVETLER · HADİSLER';

  @override
  String get welcomeSubtitle => 'Dinle. Düşün. Daha iyi yaşa.';

  @override
  String get welcomeReminderLabel => 'GÜNÜN HATIRLATMASI';

  @override
  String get welcomeQuote =>
      '«Andolsun Biz Kur\'an\'ı öğüt almak için kolaylaştırdık.»';

  @override
  String get welcomeQuoteSource => 'Kamer Suresi · 54:17';

  @override
  String get welcomeStartListening => 'Dinlemeye başla';

  @override
  String get homeResumeTitle => 'Devam et';

  @override
  String get homeNextTitle => 'Sıradaki';

  @override
  String get homeGreeting => 'Es-selâmu aleykum';

  @override
  String get changeLanguageTooltip => 'Dili değiştir';

  @override
  String get homeSearchHint => 'Sure veya numara ara...';

  @override
  String get statusNowPlaying => 'ŞİMDİ ÇALIYOR';

  @override
  String get statusDiscover => 'KEŞFET';

  @override
  String surahNumberLabel(String number) {
    return 'Sure $number';
  }

  @override
  String get openPlayer => 'Oynatıcıyı aç';

  @override
  String get listen => 'Dinle';

  @override
  String get memorizeTitle => 'Ezberle';

  @override
  String get memorizeSubtitleShort => 'Hıfz, gizleme ve test';

  @override
  String get tafsirTitleShort => 'Tefsir';

  @override
  String get tafsirSubtitleShort => 'FR, Arapça ve İngilizce';

  @override
  String get recitersTitle => 'Kariler';

  @override
  String voicesAvailableCount(int count) {
    return '$count ses mevcut';
  }

  @override
  String get offlineTitle => 'Çevrimdışı';

  @override
  String get savedSurahsSubtitle => 'Kaydedilen sureler';

  @override
  String get learnArabicAlphabetTitle => 'Arap alfabesini öğren';

  @override
  String get learnArabicAlphabetSubtitle =>
      '28 harf, 4 konum, hareke ve birleştirme';

  @override
  String get verseOfDayLabel => 'GÜNÜN AYETİ';

  @override
  String get verseOfDayQuote =>
      '«Biliniz ki kalpler ancak Allah\'ı anmakla huzur bulur.»';

  @override
  String get verseOfDaySource => 'Ra\'d Suresi · 13:28';

  @override
  String get seeAll => 'Tümünü gör';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get moreAppSubtitle => 'Sesli Kur\'an ve Hadisler';

  @override
  String get moreSectionLibrary => 'Kütüphane ve Tercihler';

  @override
  String get moreMemorizationTitle => 'Ezber ve Hıfz';

  @override
  String get moreMemorizationSubtitle => 'Aralıklı tekrar, gizleme ve test';

  @override
  String get moreTafsirTitle => 'Sure ve ayet tefsiri';

  @override
  String get moreTafsirSubtitle =>
      'Fransızca (Al-Muhtasar), Arapça ve İngilizce';

  @override
  String get moreLearnArabicTitle => 'Arapça okumayı öğren';

  @override
  String get chooseVoice => 'Bir ses seçin';

  @override
  String get moreOfflineDownloadsTitle => 'Çevrimdışı indirilenler';

  @override
  String get moreOfflineDownloadsSubtitle => 'Kaydedilen sureleri yönet';

  @override
  String get appearanceTitle => 'Görünüm';

  @override
  String get languageTitle => 'Dil';

  @override
  String get notificationsTitle => 'Bildirimler';

  @override
  String get notificationsSubtitle => 'Uyarıları yönet';

  @override
  String get aboutSectionTitle => 'Hakkında';

  @override
  String get aboutRatilni => 'Ratilni Hakkında';

  @override
  String get privacyPolicy => 'Gizlilik politikası';

  @override
  String get rateApp => 'Uygulamayı değerlendir';

  @override
  String get chooseLanguageTitle => 'Dil seçin';

  @override
  String get makkiTab => 'Mekkî';

  @override
  String get madaniTab => 'Medenî';

  @override
  String get searchSurahHint => 'Sure adı veya numarası';

  @override
  String get noSurahFound => 'Sure bulunamadı';

  @override
  String get tryAnotherSearch => 'Başka bir ad veya numara deneyin.';

  @override
  String get myFavoritesTitle => 'Favorilerim';

  @override
  String surahsCountTab(int count) {
    return 'Sureler ($count)';
  }

  @override
  String recitersCountTab(int count) {
    return 'Kariler ($count)';
  }

  @override
  String get noFavoriteSurahTitle => 'Favori sure yok';

  @override
  String get noFavoriteSurahSubtitle =>
      'Favori surelerinizi burada görmek için oynatıcıdaki kalbe dokunun.';

  @override
  String savedSurahsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kayıtlı sure',
      one: '1 kayıtlı sure',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteReciterTitle => 'Favori kari yok';

  @override
  String get noFavoriteReciterSubtitle =>
      'Hızlıca bulmak için bir karinin kalbine dokunun.';

  @override
  String reciterSelectedSnack(String name) {
    return '$name seçildi';
  }

  @override
  String get makkiLabel => 'Mekkî';

  @override
  String get madaniLabel => 'Medenî';

  @override
  String pageShort(int page) {
    return 's.$page';
  }

  @override
  String get deleteDownloadTitle => 'İndirme silinsin mi?';

  @override
  String deleteDownloadMessage(String surah, String reciter) {
    return '$surah ($reciter) artık çevrimdışı kullanılamayacak.';
  }

  @override
  String get cancel => 'İptal';

  @override
  String get delete => 'Sil';

  @override
  String downloadDeletedSnack(String surah) {
    return '$surah silindi.';
  }

  @override
  String get noDownloadsTitle => 'İndirilmiş sure yok';

  @override
  String get noDownloadsSubtitle =>
      'Çevrimdışı dinlemek için oynatıcıdan sure indirin.';

  @override
  String get searchReciterHint => 'Kari ara';

  @override
  String get surahFilterLabel => 'Sure';

  @override
  String get rewayaFilterLabel => 'Kıraat';

  @override
  String get noReciterFound => 'Kari bulunamadı';

  @override
  String get clearFilters => 'Filtreleri temizle';

  @override
  String get chooseSurahTitle => 'Bir sure seçin';

  @override
  String get chooseRewayaTitle => 'Bir kıraat (rivayet) seçin';

  @override
  String get noFilterItemsAvailable => 'Bu filtre için öğe yok.';

  @override
  String get alreadyDownloadedSnack => 'Zaten indirildi!';

  @override
  String get downloadCompleteSnack => 'İndirme tamamlandı!';

  @override
  String get downloadErrorSnack => 'İndirme hatası';

  @override
  String get nowPlayingLabel => 'Şimdi çalıyor';

  @override
  String get selectSurahPlaceholder => 'Bir sure seçin';

  @override
  String get textModeLabel => 'Metin';

  @override
  String get coverModeLabel => 'Kapak';

  @override
  String get noSurahPlaceholder => 'Sure yok';

  @override
  String get selectReciterPlaceholder => 'Bir kari seçin';

  @override
  String speedLabel(String speed) {
    return 'Hız ${speed}x';
  }

  @override
  String get timerLabel => 'Zamanlayıcı';

  @override
  String get timerFeatureName => 'Zamanlayıcı';

  @override
  String get translationLabel => 'Çeviri';

  @override
  String comingSoonMessage(String feature) {
    return '$feature yakında kullanıma sunulacak.';
  }

  @override
  String get downloadLabel => 'İndir';

  @override
  String get downloadedLabel => 'İndirildi';

  @override
  String get textAndTranslationTitle => 'Metin ve çeviri';

  @override
  String get textsUnavailable => 'Metinler mevcut değil';

  @override
  String verseNumberLabel(int num) {
    return 'Ayet $num';
  }

  @override
  String get tafsirAlMukhtasarHeader => 'TEFSİR · EL-MUHTASAR';

  @override
  String get arabicLangLabel => 'Arapça';

  @override
  String get phoneticLangLabel => 'Fonetik';

  @override
  String get frenchLangLabel => 'Fransızca';

  @override
  String verseOfTotal(int current, int total) {
    return 'Ayet $current / $total';
  }

  @override
  String get letterDetailPositionsTitle => 'Kelimedeki 4 konum';

  @override
  String get shortVowelsShortTitle => 'Kısa harekeler (Harakat)';

  @override
  String get longVowelsShortTitle => 'Uzun ünlüler (Med)';

  @override
  String get shaddaShortTitle => 'Şedde (Çift ünsüz)';

  @override
  String letterIndexOfTotal(int id, int total) {
    return 'Harf $id / $total';
  }

  @override
  String phoneticSoundLabel(String phonetic) {
    return 'Ses: [$phonetic]';
  }

  @override
  String get nonConnectorLetterNote =>
      'Bitişmeyen harf: sonraki harfe asla bağlanmaz.';

  @override
  String get posIsolatedLabel => 'Yalın';

  @override
  String get posIsolatedHint => 'Tek';

  @override
  String get posInitialLabel => 'Başta';

  @override
  String get posInitialHint => 'Baş';

  @override
  String get posMedialLabel => 'Ortada';

  @override
  String get posMedialHint => 'Orta';

  @override
  String get posFinalLabel => 'Sonda';

  @override
  String get posFinalHint => 'Son';

  @override
  String get previousLabel => 'Önceki';

  @override
  String get nextLabel => 'Sonraki';

  @override
  String get hadithsLoadError => 'Hadisler yüklenirken hata oluştu.';

  @override
  String get hadithsSearchError => 'Sonuç yok veya bağlantı hatası.';

  @override
  String get searchHadithHint => 'Bir konu ara (ör. oruç...)';

  @override
  String get noHadithFound => 'Hadis bulunamadı.';

  @override
  String get copyHadithTooltip => 'Hadisi kopyala';

  @override
  String get hadithCopiedSnack => 'Hadis kopyalandı';

  @override
  String get explanationLabel => 'Açıklama';

  @override
  String get tafsirLoadError => 'Bu sure için tefsir yüklenemedi.';

  @override
  String get tafsirEditionLoadError => 'Bu tefsir baskısı yüklenemedi.';

  @override
  String get englishLangLabel => 'İngilizce';

  @override
  String get searchSurahEllipsis => 'Sure ara...';

  @override
  String get verseSearchHint => 'Ayet no veya anahtar kelime...';

  @override
  String get retryLabel => 'Tekrar dene';

  @override
  String get noMatchingVerse => 'Eşleşen ayet yok.';

  @override
  String get tafsirUnavailableForVerse => 'Bu ayet için tefsir mevcut değil.';

  @override
  String get copyTooltip => 'Kopyala';

  @override
  String get verseAndTafsirCopiedSnack => 'Ayet ve tefsir kopyalandı';

  @override
  String get tafsirCapsHeader => 'TEFSİR';

  @override
  String get hifzTabMemorize => 'Ezberle';

  @override
  String get hifzTabQuiz => 'Test';

  @override
  String get hifzTabReviews => 'Tekrarlar';

  @override
  String get versesLoadError =>
      'Ayetler yüklenemedi. Bağlantınızı kontrol edin.';

  @override
  String get hifzScreenTitle => 'Ezberleme';

  @override
  String get verseAudioError => 'Ayet sesi çalınamadı.';

  @override
  String memorizedProgressCount(int mem, int total) {
    return '$mem / $total ayet ezberlendi';
  }

  @override
  String pagesRangeLabel(String start, String end) {
    return 'Sayfa $start–$end';
  }

  @override
  String revelationOrderLabel(String order) {
    return 'Nüzul #$order';
  }

  @override
  String get maskVisible => 'Görünür';

  @override
  String get maskHints => 'İpuçları';

  @override
  String get maskHidden => 'Gizli';

  @override
  String get simpleArabicLabel => 'Basit';

  @override
  String get translationLangTooltip => 'Çeviri dili';

  @override
  String get hideTranslation => 'Çeviriyi gizle';

  @override
  String get showTranslation => 'Çeviriyi göster';

  @override
  String verseIndexOfTotal(int current, int total) {
    return 'Ayet $current / $total';
  }

  @override
  String get sajdahObligatory => 'Vacip Secde';

  @override
  String get sajdahRecommended => 'Müstehap Secde';

  @override
  String get hideTafsir => 'Tefsiri gizle';

  @override
  String showTafsirCount(int count) {
    return 'Tefsiri gör ($count)';
  }

  @override
  String get pauseLabel => 'Duraklat';

  @override
  String repeatProgress(int count, int target) {
    return 'Tekrar $count/$target';
  }

  @override
  String get scheduledReview12h => 'Tekrar için planlandı (12s)';

  @override
  String get needsReviewLabel => 'Tekrar et';

  @override
  String get reviewedLabel => 'Tekrarlandı';

  @override
  String get memorizedLabel => 'Ezberlendi';

  @override
  String get quizMinVersesMsg =>
      'Testi başlatmak için en az 4 ayetli bir sure seçin.';

  @override
  String quizScoreLabel(int score, int total) {
    return 'Puan: $score / $total';
  }

  @override
  String get anotherQuestionLabel => 'Başka soru';

  @override
  String get quizPromptNextVerse => 'SONRAKİ AYET HANGİSİ?';

  @override
  String get quizPromptTranslation => 'HANGİ ÇEVİRİ UYUYOR?';

  @override
  String get nextQuestionLabel => 'Sonraki soru';

  @override
  String get randomVerseTitle => 'Rastgele ayet (Jaloot)';

  @override
  String get drawVerseLabel => 'Ayet çek';

  @override
  String get memorizedVersesStat => 'Ezberlenen ayetler';

  @override
  String get toReviewTodayStat => 'Bugün tekrar edilecek';

  @override
  String get reviewsEmptyHint =>
      'Aralıklı tekrarı etkinleştirmek için Ezberle sekmesinde ayetleri «Ezberlendi» olarak işaretleyin.';

  @override
  String get toReviewNowHeader => 'ŞİMDİ TEKRAR ET';

  @override
  String get memorizedVersesHeader => 'EZBERLENEN AYETLER';

  @override
  String surahVerseLabel(String surah, int verse) {
    return '$surah · Ayet $verse';
  }

  @override
  String get reviewDueLabel => 'Tekrar zamanı';

  @override
  String srsLevelLabel(int level) {
    return 'SRS Seviye $level';
  }
}
