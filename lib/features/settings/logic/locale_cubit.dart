import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';


class LocaleCubit extends Cubit<Locale> {
  static const String _storageKey = 'appLocale';

  LocaleCubit(super.initialLocale);

  
  static Future<LocaleCubit> create() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_storageKey) ?? 'en';
    return LocaleCubit(Locale(code));
  }

  Future<void> setLocale(Locale newLocale) async {
    if (newLocale.languageCode != 'en' && newLocale.languageCode != 'ar') {
      return;
    }
    emit(newLocale);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, newLocale.languageCode);
  }
}
