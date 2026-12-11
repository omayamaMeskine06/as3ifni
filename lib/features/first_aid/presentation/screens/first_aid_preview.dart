
import 'package:as3ifni/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import '../widgets/first_aid_colors.dart';
import 'first_aid_screen.dart';
import '../../data/models/first_aid_guide.dart';

/// Runs only the First Aid feature, for quick tests.

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GuideAssets.ready; // loads the image list before the first screen

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: FirstAidColors.teal),
      ),
      // Needed so AppLocalizations.of(context) works in this preview.
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      // locale: const Locale('ar'), // uncomment to test Arabic
      home: const FirstAidScreen(),
    ),
  );
}