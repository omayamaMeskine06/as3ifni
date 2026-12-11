import 'package:flutter/material.dart';

import 'app_theme.dart';

// Colours that change with dark mode, in one place.
// Use them instead of Colors.white / Color(0xFF...) so a screen follows the theme:
//
//   color: context.card
//   style: TextStyle(color: context.text)
//
// Brand colours (red, teal) look the same in both modes:
// use AppTheme.primaryRed / AppTheme.secondaryTeal directly.
extension AppPalette on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  Color get bg => isDark ? AppTheme.darkBackground : AppTheme.background;
  Color get card => isDark ? AppTheme.darkSurface : Colors.white;
  Color get text => isDark ? AppTheme.darkText : AppTheme.navy;
  Color get muted => isDark ? AppTheme.darkMutedText : AppTheme.mutedText;
  Color get border => isDark ? AppTheme.darkBorder : AppTheme.border;
}
