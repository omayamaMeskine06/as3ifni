
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'screens/home/home_screen.dart';
import 'screens/emergency/emergency_num_screen.dart';
import 'screens/contacts/contacts_screen.dart';

import 'core/theme/app_theme.dart';
import 'core/localization/generated/app_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'As3ifni',
      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,

      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],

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
      },
    );
  }
}
