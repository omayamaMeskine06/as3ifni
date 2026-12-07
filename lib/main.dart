import 'package:as3ifni/features/quizzes/presentation/screens/quiz_landing_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'features/home/presentation/screens/home_screen.dart';
import 'features/emergency/presentation/screens/emergency_num_screen.dart';
import 'features/contacts/presentation/screens/contacts_screen.dart';
import 'features/settings/presentation/screens/settings_screen.dart';
import 'features/news/presentation/screens/news_screen.dart';
import 'features/settings/presentation/screens/language_screen.dart';

import 'features/settings/logic/locale_controller.dart';
import 'l10n/generated/app_localizations.dart';
import 'core/theme/app_theme.dart';
import 'features/settings/logic/theme_controller.dart';
import 'features/settings/presentation/screens/offline_content_screen.dart';
import 'features/settings/presentation/screens/privacy_permissions_screen.dart';
import 'features/settings/presentation/screens/about_screen.dart';

import 'features/first_aid/presentation/screens/first_aid_screen.dart';
import 'features/first_aid/data/models/first_aid_guide.dart';
import 'core/database/db_helper.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await DBHelper.getDatabase();
  await ThemeController.loadTheme();
  await LocaleController.loadLocale();
  await GuideAssets.ready;
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.themeMode,
      builder: (context, currentTheme, child) {
        return ValueListenableBuilder<Locale>(
          valueListenable: LocaleController.locale,
          builder: (context, currentLocale, child) {
            return MaterialApp(
              title: 'As3ifni',
              debugShowCheckedModeBanner: false,

              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: currentTheme,

              locale: currentLocale,

              supportedLocales: const [Locale('en'), Locale('ar')],

              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],

              initialRoute: '/',
              routes: {
                '/': (context) => const HomeScreen(),
                '/emergency': (context) => const EmergencyNumScreen(),
                '/contacts': (context) => const ContactsScreen(),
                '/settings': (context) => const SettingsScreen(),
                '/news': (context) => const NewsScreen(),
                '/language': (context) => const LanguageScreen(),
                '/offline-content': (context) => const OfflineContentScreen(),
                '/privacy-permissions': (context) =>
                    const PrivacyPermissionsScreen(),
                '/about': (context) => const AboutScreen(),
                '/quiz':(context)=> const QuizLandingScreen(),
                '/first-aid': (context) => const FirstAidScreen(),
              },
            );
          },
        );
      },
    );
  }
}
