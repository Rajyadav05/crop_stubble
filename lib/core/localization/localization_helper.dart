import 'package:flutter/material.dart';
import 'package:crop_stubble/l10n/app_localizations.dart';

/// Extension to easily access localizations from BuildContext
/// Example usage: context.l10n.appTitle
extension LocalizationHelper on BuildContext {
  AppLocalizations get l10n {
    final localizations = AppLocalizations.of(this);
    if (localizations == null) {
      // In tests or edge cases where localizations aren't yet available,
      // it's safer to have a fallback strategy, but for standard flutter apps,
      // this means the widget tree is not wrapped in MaterialApp with delegates.
      throw Exception('AppLocalizations not found in context. Make sure MaterialApp has localizationsDelegates.');
    }
    return localizations;
  }
}
