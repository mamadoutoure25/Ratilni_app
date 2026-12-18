// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get letters => '28 ตัวอักษร สระ และการเชื่อมคำ';

  @override
  String get slow => 'ช้า';

  @override
  String get normal => 'ปกติ';

  @override
  String get alphabet => 'พยัญชนะ';

  @override
  String get vowels => 'สระ';

  @override
  String get assembly => 'การเชื่อมคำ';

  @override
  String get allLetters => 'ทั้งหมด (28)';

  @override
  String get nonConnectors => 'ไม่เชื่อมหลัง (6)';

  @override
  String get nonConnectingLettersRule =>
      'อักษรทั้ง 6 ตัวนี้ (ا, د, ذ, ر, ز, و) จะไม่เชื่อมกับตัวอักษรถัดไป';

  @override
  String get tapLetterHint => 'แตะตัวอักษรเพื่อดู 4 รูปแบบ สระ และฟังเสียง';

  @override
  String get chooseLetterVowelsPrompt => 'เลือกตัวอักษรเพื่อทดสอบสระทั้งหมด:';

  @override
  String get learnToRead => 'ฝึกอ่าน';

  @override
  String get shortVowelsTitle => 'สระเสียงสั้น (ฮะเราะกัต / التشكيل)';

  @override
  String get shortVowelsSubtitle =>
      'เครื่องหมายกำกับด้านบนหรือด้านล่างตัวอักษร';

  @override
  String get fathaLabel => 'ฟัตฮะฮ์ (ـَ)';

  @override
  String get fathaSound => 'เสียง [อะ] สั้น';

  @override
  String get kasraLabel => 'กัสเราะฮ์ (ـِ)';

  @override
  String get kasraSound => 'เสียง [อิ] สั้น';

  @override
  String get dammaLabel => 'ฎอมมะฮ์ (ـُ)';

  @override
  String get dammaSound => 'เสียง [อุ] สั้น';

  @override
  String get sukunLabel => 'ซุกูน (ـْ)';

  @override
  String get sukunSound => 'พยัญชนะสะกด';

  @override
  String get longVowelsTitle => 'สระเสียงยาว (มัด — ระดับ 2)';

  @override
  String get longVowelsSubtitle => 'ลากเสียงยาวด้วย ا, ي หรือ و';

  @override
  String get maddAlifLabel => 'มัด อะลิฟ';

  @override
  String get maddAlifSound => 'เสียง [อา] ยาว';

  @override
  String get maddYaLabel => 'มัด ยา';

  @override
  String get maddYaSound => 'เสียง [อี] ยาว';

  @override
  String get maddWawLabel => 'มัด วาว';

  @override
  String get maddWawSound => 'เสียง [อู] ยาว';

  @override
  String get tanweenTitle => 'ตันวีน (สระคู่ท้ายคำ)';

  @override
  String get tanweenSubtitle => 'เพิ่มเสียงนาสิก [น] ท้ายคำ';

  @override
  String get fathatanLabel => 'ฟัตฮะตัน (ـً)';

  @override
  String get fathatanSound => 'เสียง [อัน]';

  @override
  String get kasratanLabel => 'กัสเราะตัน (ـٍ)';

  @override
  String get kasratanSound => 'เสียง [อิน]';

  @override
  String get dammatanLabel => 'ฎอมมะตัน (ـٌ)';

  @override
  String get dammatanSound => 'เสียง [อุน]';

  @override
  String get shaddaTitle => 'ชัดดะฮ์ (ـّ — พยัญชนะซ้ำ)';

  @override
  String get shaddaSubtitle => 'เน้นเสียงพยัญชนะซ้ำสองเท่า';

  @override
  String get shaddaFathaLabel => 'ชัดดะฮ์ + ฟัตฮะฮ์';

  @override
  String get shaddaFathaSound => 'ซ้ำ + [อะ]';

  @override
  String get shaddaKasraLabel => 'ชัดดะฮ์ + กัสเราะฮ์';

  @override
  String get shaddaKasraSound => 'ซ้ำ + [อิ]';

  @override
  String get shaddaDammaLabel => 'ชัดดะฮ์ + ฎอมมะฮ์';

  @override
  String get shaddaDammaSound => 'ซ้ำ + [อุ]';

  @override
  String get progressiveWordsTitle => 'คำศัพท์ไล่ระดับ (พยางค์ → คำเชื่อม)';

  @override
  String get allFilter => 'ทั้งหมด';

  @override
  String levelLabel(int level) {
    return 'ระดับ $level';
  }

  @override
  String get listenWord => 'ฟังคำ';

  @override
  String get step1TapSyllables => 'ขั้นที่ 1 — แตะแต่ละพยางค์:';

  @override
  String get step2AssembleWord => 'ขั้นที่ 2 — ประกอบเป็นคำ';

  @override
  String get freeAssemblerTitle => 'ห้องฝึกประสมคำอิสระ';

  @override
  String get freeAssemblerSubtitle =>
      'เลือกสระแล้วเพิ่มตัวอักษรเพื่อดูการประกอบคำ';

  @override
  String get speakTooltip => 'ออกเสียง';

  @override
  String get clearTooltip => 'ล้าง';

  @override
  String get tapLettersBelowHint => 'แตะตัวอักษรด้านล่าง';

  @override
  String get navHome => 'หน้าแรก';

  @override
  String get navSurahs => 'ซูเราะฮ์';

  @override
  String get navFavorites => 'รายการโปรด';

  @override
  String get navHadiths => 'หะดีษ';

  @override
  String get navMore => 'เพิ่มเติม';

  @override
  String get welcomeTagline => 'อัลกุรอาน · การอ่าน · หะดีษ';

  @override
  String get welcomeSubtitle => 'ฟัง ใคร่ครวญ ใช้ชีวิตให้ดียิ่งขึ้น';

  @override
  String get welcomeReminderLabel => 'ข้อคิดประจำวัน';

  @override
  String get welcomeQuote => '«และแท้จริง เราได้ทำให้อัลกุรอานง่ายต่อการรำลึก»';

  @override
  String get welcomeQuoteSource => 'ซูเราะฮ์ อัล-เกาะมัร · 54:17';

  @override
  String get welcomeStartListening => 'เริ่มฟัง';

  @override
  String get homeResumeTitle => 'ฟังต่อ';

  @override
  String get homeNextTitle => 'ฟังถัดไป';

  @override
  String get homeGreeting => 'อัสสลามุอะลัยกุม';

  @override
  String get changeLanguageTooltip => 'เปลี่ยนภาษา';

  @override
  String get homeSearchHint => 'ค้นหาซูเราะฮ์หรือหมายเลข...';

  @override
  String get statusNowPlaying => 'กำลังเล่น';

  @override
  String get statusDiscover => 'ค้นพบ';

  @override
  String surahNumberLabel(String number) {
    return 'ซูเราะฮ์ $number';
  }

  @override
  String get openPlayer => 'เปิดเครื่องเล่น';

  @override
  String get listen => 'ฟัง';

  @override
  String get memorizeTitle => 'ท่องจำ';

  @override
  String get memorizeSubtitleShort => 'ฮิฟซ์ ซ่อนข้อความ และควิซ';

  @override
  String get tafsirTitleShort => 'ตัฟซีร';

  @override
  String get tafsirSubtitleShort => 'ฝรั่งเศส อาหรับ และอังกฤษ';

  @override
  String get recitersTitle => 'นักอ่าน';

  @override
  String voicesAvailableCount(int count) {
    return 'มี $count เสียง';
  }

  @override
  String get offlineTitle => 'ออฟไลน์';

  @override
  String get savedSurahsSubtitle => 'ซูเราะฮ์ที่บันทึกไว้';

  @override
  String get learnArabicAlphabetTitle => 'เรียนรู้อักษรอาหรับ';

  @override
  String get learnArabicAlphabetSubtitle =>
      '28 ตัวอักษร 4 ตำแหน่ง สระ และการเชื่อมคำ';

  @override
  String get verseOfDayLabel => 'อายะฮ์ประจำวัน';

  @override
  String get verseOfDayQuote =>
      '«พึงทราบเถิดว่า ด้วยการรำลึกถึงอัลลอฮ์เท่านั้นที่จิตใจจะสงบ»';

  @override
  String get verseOfDaySource => 'ซูเราะฮ์ อัร-เราะอ์ดุ · 13:28';

  @override
  String get seeAll => 'ดูทั้งหมด';

  @override
  String get themeLight => 'สว่าง';

  @override
  String get themeDark => 'มืด';

  @override
  String get themeSystem => 'ตามระบบ';

  @override
  String get moreAppSubtitle => 'อัลกุรอานเสียงและหะดีษ';

  @override
  String get moreSectionLibrary => 'คลังและการตั้งค่า';

  @override
  String get moreMemorizationTitle => 'การท่องจำและฮิฟซ์';

  @override
  String get moreMemorizationSubtitle => 'ทบทวนแบบเว้นระยะ ซ่อนข้อความ และควิซ';

  @override
  String get moreTafsirTitle => 'ตัฟซีรซูเราะฮ์และอายะฮ์';

  @override
  String get moreTafsirSubtitle => 'ฝรั่งเศส (อัล-มุคตะศ็อร) อาหรับ และอังกฤษ';

  @override
  String get moreLearnArabicTitle => 'ฝึกอ่านภาษาอาหรับ';

  @override
  String get chooseVoice => 'เลือกนักอ่าน';

  @override
  String get moreOfflineDownloadsTitle => 'ดาวน์โหลดออฟไลน์';

  @override
  String get moreOfflineDownloadsSubtitle => 'จัดการซูเราะฮ์ที่บันทึกไว้';

  @override
  String get appearanceTitle => 'รูปลักษณ์';

  @override
  String get languageTitle => 'ภาษา';

  @override
  String get notificationsTitle => 'การแจ้งเตือน';

  @override
  String get notificationsSubtitle => 'จัดการการแจ้งเตือน';

  @override
  String get aboutSectionTitle => 'เกี่ยวกับ';

  @override
  String get aboutRatilni => 'เกี่ยวกับ Ratilni';

  @override
  String get privacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get rateApp => 'ให้คะแนนแอป';

  @override
  String get chooseLanguageTitle => 'เลือกภาษา';

  @override
  String get makkiTab => 'มักกียะฮ์';

  @override
  String get madaniTab => 'มะดะนียะฮ์';

  @override
  String get searchSurahHint => 'ชื่อหรือหมายเลขซูเราะฮ์';

  @override
  String get noSurahFound => 'ไม่พบซูเราะฮ์';

  @override
  String get tryAnotherSearch => 'ลองชื่อหรือหมายเลขอื่น';

  @override
  String get myFavoritesTitle => 'รายการโปรดของฉัน';

  @override
  String surahsCountTab(int count) {
    return 'ซูเราะฮ์ ($count)';
  }

  @override
  String recitersCountTab(int count) {
    return 'นักอ่าน ($count)';
  }

  @override
  String get noFavoriteSurahTitle => 'ไม่มีซูเราะฮ์โปรด';

  @override
  String get noFavoriteSurahSubtitle =>
      'แตะรูปหัวใจในเครื่องเล่นเพื่อบันทึกซูเราะฮ์โปรดที่นี่';

  @override
  String savedSurahsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'บันทึกไว้ $count ซูเราะฮ์',
      one: 'บันทึกไว้ 1 ซูเราะฮ์',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteReciterTitle => 'ไม่มีนักอ่านโปรด';

  @override
  String get noFavoriteReciterSubtitle =>
      'แตะรูปหัวใจของนักอ่านเพื่อเข้าถึงอย่างรวดเร็วที่นี่';

  @override
  String reciterSelectedSnack(String name) {
    return 'เลือก $name แล้ว';
  }

  @override
  String get makkiLabel => 'มักกียะฮ์';

  @override
  String get madaniLabel => 'มะดะนียะฮ์';

  @override
  String pageShort(int page) {
    return 'หน้า $page';
  }

  @override
  String get deleteDownloadTitle => 'ลบไฟล์ดาวน์โหลด?';

  @override
  String deleteDownloadMessage(String surah, String reciter) {
    return '$surah ($reciter) จะไม่สามารถฟังแบบออฟไลน์ได้อีกต่อไป';
  }

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get delete => 'ลบ';

  @override
  String downloadDeletedSnack(String surah) {
    return 'ลบ $surah แล้ว';
  }

  @override
  String get noDownloadsTitle => 'ไม่มีซูเราะฮ์ที่ดาวน์โหลด';

  @override
  String get noDownloadsSubtitle =>
      'ดาวน์โหลดซูเราะฮ์จากเครื่องเล่นเพื่อฟังแบบออฟไลน์';

  @override
  String get searchReciterHint => 'ค้นหานักอ่าน';

  @override
  String get surahFilterLabel => 'ซูเราะฮ์';

  @override
  String get rewayaFilterLabel => 'การอ่าน';

  @override
  String get noReciterFound => 'ไม่พบนักอ่าน';

  @override
  String get clearFilters => 'ล้างตัวกรอง';

  @override
  String get chooseSurahTitle => 'เลือกซูเราะฮ์';

  @override
  String get chooseRewayaTitle => 'เลือกแบบการอ่าน (ริวายะฮ์)';

  @override
  String get noFilterItemsAvailable => 'ไม่มีรายการสำหรับตัวกรองนี้';

  @override
  String get alreadyDownloadedSnack => 'ดาวน์โหลดแล้ว!';

  @override
  String get downloadCompleteSnack => 'ดาวน์โหลดเสร็จสิ้น!';

  @override
  String get downloadErrorSnack => 'เกิดข้อผิดพลาดในการดาวน์โหลด';

  @override
  String get nowPlayingLabel => 'กำลังเล่น';

  @override
  String get selectSurahPlaceholder => 'เลือกซูเราะฮ์';

  @override
  String get textModeLabel => 'ข้อความ';

  @override
  String get coverModeLabel => 'หน้าปก';

  @override
  String get noSurahPlaceholder => 'ไม่มีซูเราะฮ์';

  @override
  String get selectReciterPlaceholder => 'เลือกนักอ่าน';

  @override
  String speedLabel(String speed) {
    return 'ความเร็ว ${speed}x';
  }

  @override
  String get timerLabel => 'ตัวตั้งเวลา';

  @override
  String get timerFeatureName => 'ตัวตั้งเวลา';

  @override
  String get translationLabel => 'คำแปล';

  @override
  String comingSoonMessage(String feature) {
    return '$feature จะพร้อมใช้งานเร็วๆ นี้';
  }

  @override
  String get downloadLabel => 'ดาวน์โหลด';

  @override
  String get downloadedLabel => 'ดาวน์โหลดแล้ว';

  @override
  String get textAndTranslationTitle => 'ตัวบทและคำแปล';

  @override
  String get textsUnavailable => 'ไม่มีตัวบท';

  @override
  String verseNumberLabel(int num) {
    return 'อายะฮ์ที่ $num';
  }

  @override
  String get tafsirAlMukhtasarHeader => 'ตัฟซีร · อัล-มุคตะศ็อร';

  @override
  String get arabicLangLabel => 'อาหรับ';

  @override
  String get phoneticLangLabel => 'คำอ่าน';

  @override
  String get frenchLangLabel => 'ฝรั่งเศส';

  @override
  String verseOfTotal(int current, int total) {
    return 'อายะฮ์ $current จาก $total';
  }

  @override
  String get letterDetailPositionsTitle => '4 ตำแหน่งในคำ';

  @override
  String get shortVowelsShortTitle => 'สระเสียงสั้น (ฮะเราะกัต)';

  @override
  String get longVowelsShortTitle => 'สระเสียงยาว (มัด)';

  @override
  String get shaddaShortTitle => 'ชัดดะฮ์ (พยัญชนะซ้ำ)';

  @override
  String letterIndexOfTotal(int id, int total) {
    return 'อักษร $id / $total';
  }

  @override
  String phoneticSoundLabel(String phonetic) {
    return 'เสียง: [$phonetic]';
  }

  @override
  String get nonConnectorLetterNote =>
      'อักษรไม่เชื่อมหลัง: ไม่เชื่อมกับตัวอักษรถัดไป';

  @override
  String get posIsolatedLabel => 'อิสระ';

  @override
  String get posIsolatedHint => 'เดี่ยว';

  @override
  String get posInitialLabel => 'ต้นคำ';

  @override
  String get posInitialHint => 'เริ่ม';

  @override
  String get posMedialLabel => 'กลางคำ';

  @override
  String get posMedialHint => 'กลาง';

  @override
  String get posFinalLabel => 'ท้ายคำ';

  @override
  String get posFinalHint => 'ท้าย';

  @override
  String get previousLabel => 'ก่อนหน้า';

  @override
  String get nextLabel => 'ถัดไป';

  @override
  String get hadithsLoadError => 'เกิดข้อผิดพลาดในการโหลดหะดีษ';

  @override
  String get hadithsSearchError => 'ไม่พบผลลัพธ์หรือการเชื่อมต่อขัดข้อง';

  @override
  String get searchHadithHint => 'ค้นหาหัวข้อ (เช่น การถือศีลอด...)';

  @override
  String get noHadithFound => 'ไม่พบหะดีษ';

  @override
  String get copyHadithTooltip => 'คัดลอกหะดีษ';

  @override
  String get hadithCopiedSnack => 'คัดลอกหะดีษแล้ว';

  @override
  String get explanationLabel => 'คำอธิบาย';

  @override
  String get tafsirLoadError => 'ไม่สามารถโหลดตัฟซีรสำหรับซูเราะฮ์นี้ได้';

  @override
  String get tafsirEditionLoadError => 'ไม่สามารถโหลดตัฟซีรฉบับนี้ได้';

  @override
  String get englishLangLabel => 'อังกฤษ';

  @override
  String get searchSurahEllipsis => 'ค้นหาซูเราะฮ์...';

  @override
  String get verseSearchHint => 'หมายเลขอายะฮ์หรือคำค้น...';

  @override
  String get retryLabel => 'ลองใหม่';

  @override
  String get noMatchingVerse => 'ไม่พบอายะฮ์ที่ตรงกัน';

  @override
  String get tafsirUnavailableForVerse => 'ไม่มีตัฟซีรสำหรับอายะฮ์นี้';

  @override
  String get copyTooltip => 'คัดลอก';

  @override
  String get verseAndTafsirCopiedSnack => 'คัดลอกอายะฮ์และตัฟซีรแล้ว';

  @override
  String get tafsirCapsHeader => 'ตัฟซีร';

  @override
  String get hifzTabMemorize => 'ท่องจำ';

  @override
  String get hifzTabQuiz => 'ควิซ';

  @override
  String get hifzTabReviews => 'ทบทวน';

  @override
  String get versesLoadError =>
      'ไม่สามารถโหลดอายะฮ์ได้ โปรดตรวจสอบการเชื่อมต่อ';

  @override
  String get hifzScreenTitle => 'การท่องจำ';

  @override
  String get verseAudioError => 'ไม่สามารถเล่นเสียงอายะฮ์ได้';

  @override
  String memorizedProgressCount(int mem, int total) {
    return 'ท่องจำแล้ว $mem / $total อายะฮ์';
  }

  @override
  String pagesRangeLabel(String start, String end) {
    return 'หน้า $start–$end';
  }

  @override
  String revelationOrderLabel(String order) {
    return 'ลำดับลง #$order';
  }

  @override
  String get maskVisible => 'แสดง';

  @override
  String get maskHints => 'คำใบ้';

  @override
  String get maskHidden => 'ซ่อน';

  @override
  String get simpleArabicLabel => 'แบบง่าย';

  @override
  String get translationLangTooltip => 'ภาษาคำแปล';

  @override
  String get hideTranslation => 'ซ่อนคำแปล';

  @override
  String get showTranslation => 'แสดงคำแปล';

  @override
  String verseIndexOfTotal(int current, int total) {
    return 'อายะฮ์ $current / $total';
  }

  @override
  String get sajdahObligatory => 'สุญูดวาญิบ';

  @override
  String get sajdahRecommended => 'สุญูดสุนัต';

  @override
  String get hideTafsir => 'ซ่อนตัฟซีร';

  @override
  String showTafsirCount(int count) {
    return 'ดูตัฟซีร ($count)';
  }

  @override
  String get pauseLabel => 'หยุดชั่วคราว';

  @override
  String repeatProgress(int count, int target) {
    return 'ซ้ำ $count/$target';
  }

  @override
  String get scheduledReview12h => 'ตั้งเวลาทบทวนแล้ว (12 ชม.)';

  @override
  String get needsReviewLabel => 'ทบทวน';

  @override
  String get reviewedLabel => 'ทบทวนแล้ว';

  @override
  String get memorizedLabel => 'จำแล้ว';

  @override
  String get quizMinVersesMsg =>
      'เลือกซูเราะฮ์ที่มีอย่างน้อย 4 อายะฮ์เพื่อเริ่มควิซ';

  @override
  String quizScoreLabel(int score, int total) {
    return 'คะแนน: $score / $total';
  }

  @override
  String get anotherQuestionLabel => 'คำถามอื่น';

  @override
  String get quizPromptNextVerse => 'อายะฮ์ถัดไปคือข้อใด?';

  @override
  String get quizPromptTranslation => 'คำแปลใดตรงกัน?';

  @override
  String get nextQuestionLabel => 'คำถามถัดไป';

  @override
  String get randomVerseTitle => 'สุ่มอายะฮ์ (Jaloot)';

  @override
  String get drawVerseLabel => 'สุ่มอายะฮ์';

  @override
  String get memorizedVersesStat => 'อายะฮ์ที่จำแล้ว';

  @override
  String get toReviewTodayStat => 'ต้องทบทวนวันนี้';

  @override
  String get reviewsEmptyHint =>
      'ทำเครื่องหมายอายะฮ์ว่า «จำแล้ว» ในแท็บท่องจำเพื่อเปิดใช้การทบทวนแบบเว้นระยะ';

  @override
  String get toReviewNowHeader => 'ทบทวนตอนนี้';

  @override
  String get memorizedVersesHeader => 'อายะฮ์ที่จำแล้ว';

  @override
  String surahVerseLabel(String surah, int verse) {
    return '$surah · อายะฮ์ $verse';
  }

  @override
  String get reviewDueLabel => 'ถึงเวลาทบทวน';

  @override
  String srsLevelLabel(int level) {
    return 'ระดับ SRS $level';
  }
}
