import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme.dart';
import 'core/cover_helper.dart';
import 'controllers/app_provider.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'views/screens/welcome_screen.dart';
import 'utils/l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CoverHelper.loadCovers();
  await JustAudioBackground.init(
    androidNotificationChannelId: 'com.ryanheise.bg_demo.channel.audio',
    androidNotificationChannelName: 'Audio playback',
    androidNotificationOngoing: true,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppProvider()..init()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.select<AppProvider, ThemeMode>((p) => p.themeMode);
    final currentLocale =
        context.select<AppProvider, String>((p) => p.currentLocale);
    final effectiveLocale = switch (currentLocale.toLowerCase()) {
      'eng' || 'en' => 'en',
      'fr' || 'fre' || 'fra' => 'fr',
      'ar' || 'ara' => 'ar',
      'es' || 'esp' || 'spa' => 'es',
      'ru' || 'rus' => 'ru',
      'de' || 'ger' || 'deu' => 'de',
      'tr' || 'tur' => 'tr',
      'zh' || 'chn' || 'zho' => 'zh',
      'th' || 'tha' => 'th',
      'ur' || 'urd' => 'ur',
      'bn' || 'ben' => 'bn',
      'bs' || 'bos' => 'bs',
      'ug' || 'uig' => 'ug',
      'fa' || 'per' || 'fas' => 'fa',
      _ => 'en',
    };

    return MaterialApp(
      title: 'Ratilni',
      debugShowCheckedModeBanner: false,
      locale: Locale(effectiveLocale),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      home: const WelcomeScreen(),
    );
  }
}
