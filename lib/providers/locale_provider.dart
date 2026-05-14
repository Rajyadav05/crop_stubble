import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/localization/language_constants.dart';

class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier([Locale? initialLocale])
      : super(initialLocale ?? const Locale(LanguageConstants.englishCode));

  static Future<Locale> loadSavedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs
            .getString(LanguageConstants.prefSelectedLanguageCode)
            ?.trim()
            .toLowerCase() ??
        LanguageConstants.englishCode;

    final locale = Locale(languageCode);
    if (!LanguageConstants.supportedLocales.contains(locale)) {
      return const Locale(LanguageConstants.englishCode);
    }

    return locale;
  }

  Future<void> setLocale(Locale locale) async {
    if (!LanguageConstants.supportedLocales.contains(locale)) return;

    state = locale;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      LanguageConstants.prefSelectedLanguageCode,
      locale.languageCode,
    );
  }
}

final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  return LocaleNotifier();
});
