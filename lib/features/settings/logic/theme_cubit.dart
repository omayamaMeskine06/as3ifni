import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  static const String _storageKey = 'isDarkMode';

  ThemeCubit(super.initialMode);

  static Future<ThemeCubit> create() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_storageKey) ?? false;
    return ThemeCubit(isDark ? ThemeMode.dark : ThemeMode.light);
  }

  Future<void> setDark(bool isDark) async {
    emit(isDark ? ThemeMode.dark : ThemeMode.light);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_storageKey, isDark);
  }
}
