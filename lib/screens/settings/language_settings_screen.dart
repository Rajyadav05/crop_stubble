import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/localization/language_constants.dart';
import '../../core/localization/localization_helper.dart';
import '../../providers/locale_provider.dart';
import '../../widgets/settings/language_option_tile.dart';

class LanguageSettingsScreen extends ConsumerWidget {
  const LanguageSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(localeProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: Text(context.l10n.languageSettings),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.selectLanguage,
              style: const TextStyle(color: Colors.white54, fontSize: 14),
            ),
            const SizedBox(height: 24),
            
            LanguageOptionTile(
              title: context.l10n.english,
              subtitle: 'English',
              isSelected: currentLocale.languageCode == LanguageConstants.englishCode,
              onTap: () {
                ref.read(localeProvider.notifier).setLocale(const Locale(LanguageConstants.englishCode));
              },
            ),
            const SizedBox(height: 12),
            
            LanguageOptionTile(
              title: context.l10n.hindi,
              subtitle: 'Hindi',
              isSelected: currentLocale.languageCode == LanguageConstants.hindiCode,
              onTap: () {
                ref.read(localeProvider.notifier).setLocale(const Locale(LanguageConstants.hindiCode));
              },
            ),
            const SizedBox(height: 12),
            
            LanguageOptionTile(
              title: context.l10n.marathi,
              subtitle: 'Marathi',
              isSelected: currentLocale.languageCode == LanguageConstants.marathiCode,
              onTap: () {
                ref.read(localeProvider.notifier).setLocale(const Locale(LanguageConstants.marathiCode));
              },
            ),
          ],
        ),
      ),
    );
  }
}
