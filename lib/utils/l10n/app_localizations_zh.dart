// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get letters => '28个字母、元音和连写';

  @override
  String get slow => '慢速';

  @override
  String get normal => '正常';

  @override
  String get alphabet => '字母表';

  @override
  String get vowels => '元音';

  @override
  String get assembly => '拼读';

  @override
  String get allLetters => '全部 (28)';

  @override
  String get nonConnectors => '不连写 (6)';

  @override
  String get nonConnectingLettersRule => '这6个字母 (ا, د, ذ, ر, ز, و) 从不与后面的字母连写。';

  @override
  String get tapLetterHint => '点击字母查看其4种形式、元音并收听发音。';

  @override
  String get chooseLetterVowelsPrompt => '选择一个字母以测试其所有元音：';

  @override
  String get learnToRead => '学习拼读';

  @override
  String get shortVowelsTitle => '短元音 (Harakat / التشكيل)';

  @override
  String get shortVowelsSubtitle => '置于字母上方或下方的组合符号。';

  @override
  String get fathaLabel => 'Fatha (ـَ)';

  @override
  String get fathaSound => '短音 [a]';

  @override
  String get kasraLabel => 'Kasra (ـِ)';

  @override
  String get kasraSound => '短音 [i]';

  @override
  String get dammaLabel => 'Damma (ـُ)';

  @override
  String get dammaSound => '短音 [u]';

  @override
  String get sukunLabel => 'Sukun (ـْ)';

  @override
  String get sukunSound => '无元音辅音';

  @override
  String get longVowelsTitle => '长元音 (Madd — 第2级)';

  @override
  String get longVowelsSubtitle => '用 ا、ي 或 و 拉长发音。';

  @override
  String get maddAlifLabel => 'Madd Alif';

  @override
  String get maddAlifSound => '长音 [ā]';

  @override
  String get maddYaLabel => 'Madd Ya';

  @override
  String get maddYaSound => '长音 [ī]';

  @override
  String get maddWawLabel => 'Madd Waw';

  @override
  String get maddWawSound => '长音 [ū]';

  @override
  String get tanweenTitle => 'Tanween (双元音尾音)';

  @override
  String get tanweenSubtitle => '在词尾添加鼻音 [n]。';

  @override
  String get fathatanLabel => 'Fathatan (ـً)';

  @override
  String get fathatanSound => '[an] 音';

  @override
  String get kasratanLabel => 'Kasratan (ـٍ)';

  @override
  String get kasratanSound => '[in] 音';

  @override
  String get dammatanLabel => 'Dammatan (ـٌ)';

  @override
  String get dammatanSound => '[un] 音';

  @override
  String get shaddaTitle => 'Shadda (ـّ — 重读辅音)';

  @override
  String get shaddaSubtitle => '加倍辅音的发音力度。';

  @override
  String get shaddaFathaLabel => 'Shadda + Fatha';

  @override
  String get shaddaFathaSound => '重读 + [a]';

  @override
  String get shaddaKasraLabel => 'Shadda + Kasra';

  @override
  String get shaddaKasraSound => '重读 + [i]';

  @override
  String get shaddaDammaLabel => 'Shadda + Damma';

  @override
  String get shaddaDammaSound => '重读 + [u]';

  @override
  String get progressiveWordsTitle => '进阶词汇 (音节 → 连写词)';

  @override
  String get allFilter => '全部';

  @override
  String levelLabel(int level) {
    return '第 $level 级';
  }

  @override
  String get listenWord => '收听单词';

  @override
  String get step1TapSyllables => '第1步 — 点击每个音节：';

  @override
  String get step2AssembleWord => '第2步 — 组合单词';

  @override
  String get freeAssemblerTitle => '自由拼词工坊';

  @override
  String get freeAssemblerSubtitle => '选择一个元音，然后添加字母以查看单词拼写。';

  @override
  String get speakTooltip => '朗读';

  @override
  String get clearTooltip => '清除';

  @override
  String get tapLettersBelowHint => '点击下方字母';

  @override
  String get navHome => '首页';

  @override
  String get navSurahs => '章节';

  @override
  String get navFavorites => '收藏';

  @override
  String get navHadiths => '圣训';

  @override
  String get navMore => '更多';

  @override
  String get welcomeTagline => '古兰经 · 诵读 · 圣训';

  @override
  String get welcomeSubtitle => '聆听。思考。更好生活。';

  @override
  String get welcomeReminderLabel => '每日提醒';

  @override
  String get welcomeQuote => '«我确已使古兰经易于记忆。»';

  @override
  String get welcomeQuoteSource => '月亮章 · 54:17';

  @override
  String get welcomeStartListening => '开始聆听';

  @override
  String get homeResumeTitle => '继续收听';

  @override
  String get homeNextTitle => '接下来收听';

  @override
  String get homeGreeting => 'As-salamu alaykum';

  @override
  String get changeLanguageTooltip => '更改语言';

  @override
  String get homeSearchHint => '搜索章节名称或编号...';

  @override
  String get statusNowPlaying => '正在播放';

  @override
  String get statusDiscover => '探索';

  @override
  String surahNumberLabel(String number) {
    return '第 $number 章';
  }

  @override
  String get openPlayer => '打开播放器';

  @override
  String get listen => '收听';

  @override
  String get memorizeTitle => '背诵';

  @override
  String get memorizeSubtitleShort => 'Hifz、遮罩与测验';

  @override
  String get tafsirTitleShort => '经注';

  @override
  String get tafsirSubtitleShort => '法语、阿拉伯语和英语';

  @override
  String get recitersTitle => '诵读者';

  @override
  String voicesAvailableCount(int count) {
    return '$count 位诵读者可用';
  }

  @override
  String get offlineTitle => '离线';

  @override
  String get savedSurahsSubtitle => '已保存的章节';

  @override
  String get learnArabicAlphabetTitle => '学习阿拉伯字母';

  @override
  String get learnArabicAlphabetSubtitle => '28个字母、4种位置、元音和连写';

  @override
  String get verseOfDayLabel => '每日经文';

  @override
  String get verseOfDayQuote => '«真的，纪念安拉，心灵才能得到平静。»';

  @override
  String get verseOfDaySource => '雷霆章 · 13:28';

  @override
  String get seeAll => '查看全部';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get moreAppSubtitle => '古兰经音频与圣训';

  @override
  String get moreSectionLibrary => '资料库与偏好设置';

  @override
  String get moreMemorizationTitle => '背诵与 Hifz';

  @override
  String get moreMemorizationSubtitle => '间隔重复、遮罩与测验';

  @override
  String get moreTafsirTitle => '章节与经文经注';

  @override
  String get moreTafsirSubtitle => '法语 (Al-Mukhtasar)、阿拉伯语和英语';

  @override
  String get moreLearnArabicTitle => '学习阅读阿拉伯语';

  @override
  String get chooseVoice => '选择诵读者';

  @override
  String get moreOfflineDownloadsTitle => '离线下载';

  @override
  String get moreOfflineDownloadsSubtitle => '管理已保存的章节';

  @override
  String get appearanceTitle => '外观';

  @override
  String get languageTitle => '语言';

  @override
  String get notificationsTitle => '通知';

  @override
  String get notificationsSubtitle => '管理提醒';

  @override
  String get aboutSectionTitle => '关于';

  @override
  String get aboutRatilni => '关于 Ratilni';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get rateApp => '评价应用';

  @override
  String get chooseLanguageTitle => '选择语言';

  @override
  String get makkiTab => '麦加章';

  @override
  String get madaniTab => '麦地那章';

  @override
  String get searchSurahHint => '章节名称或编号';

  @override
  String get noSurahFound => '未找到章节';

  @override
  String get tryAnotherSearch => '请尝试其他名称或编号。';

  @override
  String get myFavoritesTitle => '我的收藏';

  @override
  String surahsCountTab(int count) {
    return '章节 ($count)';
  }

  @override
  String recitersCountTab(int count) {
    return '诵读者 ($count)';
  }

  @override
  String get noFavoriteSurahTitle => '暂无收藏章节';

  @override
  String get noFavoriteSurahSubtitle => '点击播放器中的爱心图标即可在此查看收藏的章节。';

  @override
  String savedSurahsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已保存 $count 章',
      one: '已保存 1 章',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteReciterTitle => '暂无收藏诵读者';

  @override
  String get noFavoriteReciterSubtitle => '点击诵读者的爱心图标即可快速在此找到。';

  @override
  String reciterSelectedSnack(String name) {
    return '已选择 $name';
  }

  @override
  String get makkiLabel => '麦加';

  @override
  String get madaniLabel => '麦地那';

  @override
  String pageShort(int page) {
    return '第$page页';
  }

  @override
  String get deleteDownloadTitle => '删除下载？';

  @override
  String deleteDownloadMessage(String surah, String reciter) {
    return '$surah ($reciter) 将无法再离线收听。';
  }

  @override
  String get cancel => '取消';

  @override
  String get delete => '删除';

  @override
  String downloadDeletedSnack(String surah) {
    return '已删除 $surah。';
  }

  @override
  String get noDownloadsTitle => '暂无已下载章节';

  @override
  String get noDownloadsSubtitle => '从播放器下载章节即可离线收听。';

  @override
  String get searchReciterHint => '搜索诵读者';

  @override
  String get surahFilterLabel => '章节';

  @override
  String get rewayaFilterLabel => '诵读传述';

  @override
  String get noReciterFound => '未找到诵读者';

  @override
  String get clearFilters => '清除筛选';

  @override
  String get chooseSurahTitle => '选择章节';

  @override
  String get chooseRewayaTitle => '选择传述 (Rewaya)';

  @override
  String get noFilterItemsAvailable => '此筛选器没有可用项目。';

  @override
  String get alreadyDownloadedSnack => '已下载！';

  @override
  String get downloadCompleteSnack => '下载完成！';

  @override
  String get downloadErrorSnack => '下载出错';

  @override
  String get nowPlayingLabel => '正在播放';

  @override
  String get selectSurahPlaceholder => '选择章节';

  @override
  String get textModeLabel => '文本';

  @override
  String get coverModeLabel => '封面';

  @override
  String get noSurahPlaceholder => '无章节';

  @override
  String get selectReciterPlaceholder => '选择诵读者';

  @override
  String speedLabel(String speed) {
    return '倍速 ${speed}x';
  }

  @override
  String get timerLabel => '定时';

  @override
  String get timerFeatureName => '定时器';

  @override
  String get translationLabel => '翻译';

  @override
  String comingSoonMessage(String feature) {
    return '$feature即将推出。';
  }

  @override
  String get downloadLabel => '下载';

  @override
  String get downloadedLabel => '已下载';

  @override
  String get textAndTranslationTitle => '文本与翻译';

  @override
  String get textsUnavailable => '文本不可用';

  @override
  String verseNumberLabel(int num) {
    return '第 $num 节';
  }

  @override
  String get tafsirAlMukhtasarHeader => '经注 · AL-MUKHTASAR';

  @override
  String get arabicLangLabel => '阿拉伯语';

  @override
  String get phoneticLangLabel => '音标';

  @override
  String get frenchLangLabel => '法语';

  @override
  String verseOfTotal(int current, int total) {
    return '第 $current 节，共 $total 节';
  }

  @override
  String get letterDetailPositionsTitle => '词中的4种位置';

  @override
  String get shortVowelsShortTitle => '短元音 (Harakat)';

  @override
  String get longVowelsShortTitle => '长元音 (Madd)';

  @override
  String get shaddaShortTitle => 'Shadda (重读辅音)';

  @override
  String letterIndexOfTotal(int id, int total) {
    return '字母 $id / $total';
  }

  @override
  String phoneticSoundLabel(String phonetic) {
    return '发音：[$phonetic]';
  }

  @override
  String get nonConnectorLetterNote => '不连写字母：从不与后面的字母相连。';

  @override
  String get posIsolatedLabel => '独立';

  @override
  String get posIsolatedHint => '单独';

  @override
  String get posInitialLabel => '词首';

  @override
  String get posInitialHint => '开头';

  @override
  String get posMedialLabel => '词中';

  @override
  String get posMedialHint => '中间';

  @override
  String get posFinalLabel => '词尾';

  @override
  String get posFinalHint => '结尾';

  @override
  String get previousLabel => '上一个';

  @override
  String get nextLabel => '下一个';

  @override
  String get hadithsLoadError => '加载圣训失败。';

  @override
  String get hadithsSearchError => '无结果或连接错误。';

  @override
  String get searchHadithHint => '搜索主题（如：斋戒...）';

  @override
  String get noHadithFound => '未找到圣训。';

  @override
  String get copyHadithTooltip => '复制圣训';

  @override
  String get hadithCopiedSnack => '已复制圣训';

  @override
  String get explanationLabel => '解释';

  @override
  String get tafsirLoadError => '无法加载本章经注。';

  @override
  String get tafsirEditionLoadError => '无法加载此经注版本。';

  @override
  String get englishLangLabel => '英语';

  @override
  String get searchSurahEllipsis => '搜索章节...';

  @override
  String get verseSearchHint => '节号或关键词...';

  @override
  String get retryLabel => '重试';

  @override
  String get noMatchingVerse => '没有匹配的经文。';

  @override
  String get tafsirUnavailableForVerse => '此节经注不可用。';

  @override
  String get copyTooltip => '复制';

  @override
  String get verseAndTafsirCopiedSnack => '已复制经文和经注';

  @override
  String get tafsirCapsHeader => '经注';

  @override
  String get hifzTabMemorize => '背诵';

  @override
  String get hifzTabQuiz => '测验';

  @override
  String get hifzTabReviews => '复习';

  @override
  String get versesLoadError => '无法加载经文，请检查网络连接。';

  @override
  String get hifzScreenTitle => '背诵';

  @override
  String get verseAudioError => '无法播放经文音频。';

  @override
  String memorizedProgressCount(int mem, int total) {
    return '已背诵 $mem / $total 节';
  }

  @override
  String pagesRangeLabel(String start, String end) {
    return '第 $start–$end 页';
  }

  @override
  String revelationOrderLabel(String order) {
    return '降示 #$order';
  }

  @override
  String get maskVisible => '显示';

  @override
  String get maskHints => '提示';

  @override
  String get maskHidden => '隐藏';

  @override
  String get simpleArabicLabel => '简化';

  @override
  String get translationLangTooltip => '翻译语言';

  @override
  String get hideTranslation => '隐藏翻译';

  @override
  String get showTranslation => '显示翻译';

  @override
  String verseIndexOfTotal(int current, int total) {
    return '第 $current / $total 节';
  }

  @override
  String get sajdahObligatory => '必须叩头';

  @override
  String get sajdahRecommended => '建议叩头';

  @override
  String get hideTafsir => '隐藏经注';

  @override
  String showTafsirCount(int count) {
    return '查看经注 ($count)';
  }

  @override
  String get pauseLabel => '暂停';

  @override
  String repeatProgress(int count, int target) {
    return '重复 $count/$target';
  }

  @override
  String get scheduledReview12h => '已安排复习 (12小时后)';

  @override
  String get needsReviewLabel => '待复习';

  @override
  String get reviewedLabel => '已复习';

  @override
  String get memorizedLabel => '已背诵';

  @override
  String get quizMinVersesMsg => '请选择至少包含4节经文的章节以开始测验。';

  @override
  String quizScoreLabel(int score, int total) {
    return '得分：$score / $total';
  }

  @override
  String get anotherQuestionLabel => '换一题';

  @override
  String get quizPromptNextVerse => '下一节经文是什么？';

  @override
  String get quizPromptTranslation => '哪一项翻译正确？';

  @override
  String get nextQuestionLabel => '下一题';

  @override
  String get randomVerseTitle => '随机经文 (Jaloot)';

  @override
  String get drawVerseLabel => '抽取经文';

  @override
  String get memorizedVersesStat => '已背诵经文';

  @override
  String get toReviewTodayStat => '今日待复习';

  @override
  String get reviewsEmptyHint => '在“背诵”标签中将经文标记为“已背诵”以启用间隔重复。';

  @override
  String get toReviewNowHeader => '立即复习';

  @override
  String get memorizedVersesHeader => '已背诵经文';

  @override
  String surahVerseLabel(String surah, int verse) {
    return '$surah · 第 $verse 节';
  }

  @override
  String get reviewDueLabel => '到期复习';

  @override
  String srsLevelLabel(int level) {
    return 'SRS 等级 $level';
  }
}
