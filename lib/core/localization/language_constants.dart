import 'package:flutter/material.dart';

class LanguageConstants {
  static const String prefSelectedLanguageCode = 'SelectedLanguageCode';

  static const String englishCode = 'en';
  static const String hindiCode = 'hi';
  static const String marathiCode = 'mr';

  static const List<Locale> supportedLocales = [
    Locale(englishCode),
    Locale(hindiCode),
    Locale(marathiCode),
  ];

  static String getLanguageName(String code) {
    switch (code) {
      case hindiCode:
        return 'हिंदी (Hindi)';
      case marathiCode:
        return 'मराठी (Marathi)';
      case englishCode:
      default:
        return 'English';
    }
  }
}
