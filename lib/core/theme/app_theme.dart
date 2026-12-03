
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // App colors
  static const Color primaryRed = Color(0xFFE53945);
  static const Color darkRed = Color(0xFFC72735);
  static const Color secondaryTeal = Color(0xFF159B96);
  static const Color navy = Color(0xFF17243A);
  static const Color background = Color(0xFFF7F8FC);
  static const Color mutedText = Color(0xFF6D7788);
  static const Color border = Color(0xFFE8EBF1);

  // Dark mode colors
  static const Color darkBackground = Color(0xFF111827);
  static const Color darkSurface = Color(0xFF1F2937);
  static const Color darkText = Color(0xFFF3F4F6);
  static const Color darkMutedText = Color(0xFF9CA3AF);
  static const Color darkBorder = Color(0xFF374151);

  // Global light theme
  static ThemeData get lightTheme {
    final baseTheme = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryRed,
        brightness: Brightness.light,
        primary: primaryRed,
        secondary: secondaryTeal,
        surface: Colors.white,
      ),
    );

    return baseTheme.copyWith(
      textTheme: GoogleFonts.dmSansTextTheme(
        baseTheme.textTheme,
      ),
    );
  }

  // Global dark theme
  static ThemeData get darkTheme {
    final baseTheme = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBackground,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryRed,
        brightness: Brightness.dark,
        primary: primaryRed,
        secondary: secondaryTeal,
        surface: darkSurface,
      ),
      dividerColor: darkBorder,
      cardColor: darkSurface,
    );

    return baseTheme.copyWith(
      textTheme: GoogleFonts.dmSansTextTheme(
        baseTheme.textTheme,
      ).apply(
        bodyColor: darkText,
        displayColor: darkText,
      ),
    );
  }
}
