import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/localization/language_constants.dart';

class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier() : super(const Locale(LanguageConstants.englishCode)) {
    _loadLocale();
  }

  Future<void> _loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString(LanguageConstants.prefSelectedLanguageCode) ?? LanguageConstants.englishCode;
    state = Locale(languageCode);
  }

  Future<void> setLocale(Locale locale) async {
    if (!LanguageConstants.supportedLocales.contains(locale)) return;
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(LanguageConstants.prefSelectedLanguageCode, locale.languageCode);
    state = locale;
  }
}

final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  return LocaleNotifier();
});
