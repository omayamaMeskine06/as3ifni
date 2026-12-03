<<<<<<< HEAD


import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleController {
  static const String _storageKey = 'appLocale';

  static final ValueNotifier<Locale> locale =
      ValueNotifier(const Locale('en'));


  // Load the saved language when the app starts.
  static Future<void> loadLocale() async {
    final preferences = await SharedPreferences.getInstance();
    final languageCode = preferences.getString(_storageKey) ?? 'en';

    locale.value = Locale(languageCode);
  }

  // Change the language and save the user's choice.

  static Future<void> setLocale(Locale newLocale) async {
    if (newLocale.languageCode != 'en' &&
        newLocale.languageCode != 'ar') {
      return;
    }

    locale.value = newLocale;

    final preferences = await SharedPreferences.getInstance();

    await preferences.setString(
      _storageKey,
      newLocale.languageCode,
    );

  }
}
