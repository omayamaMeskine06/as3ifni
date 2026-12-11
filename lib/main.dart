import 'package:as3ifni/features/quizzes/presentation/screens/quiz_landing_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'features/home/presentation/screens/home_screen.dart';
import 'features/emergency/presentation/screens/emergency_num_screen.dart';
import 'features/contacts/presentation/screens/contacts_screen.dart';
import 'features/settings/presentation/screens/settings_screen.dart';
import 'features/news/presentation/screens/news_screen.dart';
import 'features/settings/presentation/screens/language_screen.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/settings/logic/theme_cubit.dart';
import 'features/settings/logic/locale_cubit.dart';
import 'l10n/generated/app_localizations.dart';
import 'core/theme/app_theme.dart';
import 'features/settings/presentation/screens/offline_content_screen.dart';
import 'features/settings/presentation/screens/privacy_permissions_screen.dart';
import 'features/settings/presentation/screens/about_screen.dart';

import 'features/first_aid/presentation/screens/first_aid_screen.dart';
import 'features/first_aid/data/models/first_aid_guide.dart';
import 'core/database/db_helper.dart';

import 'features/contacts/logic/contacts_cubit.dart';
import 'features/sos/logic/sos_cubit.dart';

import 'features/news/logic/news_cubit.dart';

import 'features/settings/logic/settings_cubit.dart';


import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'core/services/fcm_service.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await DBHelper.getDatabase();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FcmService.init().catchError(
    (_) {},
  ); // never blocks or crashes the app offline
  final themeCubit = await ThemeCubit.create();
  final localeCubit = await LocaleCubit.create();
  await GuideAssets.ready;
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => themeCubit),
        BlocProvider(create: (_) => localeCubit),
        BlocProvider(create: (_) => ContactsCubit()),
        BlocProvider(create: (_) => SosCubit()),
        BlocProvider(create: (_) => NewsCubit()),
        BlocProvider(create: (_) => SettingsCubit()),

      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, currentTheme) {
        return BlocBuilder<LocaleCubit, Locale>(
          builder: (context, currentLocale) {
            return MaterialApp(
              title: 'As3ifni',
              debugShowCheckedModeBanner: false,
              navigatorKey: FcmService.navigatorKey,
              scaffoldMessengerKey: FcmService.messengerKey,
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
                '/quiz': (context) => const QuizLandingScreen(),
                '/first-aid': (context) => const FirstAidScreen(),
              },
            );
          },
        );
      },
    );
  }
}
