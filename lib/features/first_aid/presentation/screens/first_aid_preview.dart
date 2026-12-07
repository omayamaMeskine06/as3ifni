
import 'package:flutter/material.dart';
import '../widgets/first_aid_colors.dart';
import 'first_aid_screen.dart';
import '../../data/models/first_aid_guide.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GuideAssets.ready; // loads the image list before the first screen

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: FirstAidColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: FirstAidColors.teal),
      ),
      home: const FirstAidScreen(),
    ),
  );
}