import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/user_profile_provider.dart';
import '../../l10n/app_localizations.dart';
import 'preferences_provider.dart';

const _lastLanguage = 'lastAppLanguage';

Locale? _supported(String? code) {
  for (final locale in AppLocalizations.supportedLocales) {
    if (locale.languageCode == code) return locale;
  }
  return null;
}

final appLocaleProvider = Provider<Locale>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  final profile = ref.watch(userProfileProvider).value;
  return _supported(profile?.language) ??
      _supported(prefs.getString(_lastLanguage)) ??
      const Locale('nl');
});

// Keep the last profile language available to the signed-out routes.
void rememberAppLanguage(ProviderContainer container) {
  final prefs = container.read(sharedPreferencesProvider);
  container.listen(userProfileProvider, (_, next) async {
    final code = _supported(next.value?.language)?.languageCode;
    if (code == null || prefs.getString(_lastLanguage) == code) return;
    try {
      await prefs.setString(_lastLanguage, code);
    } on Exception {
      // Storage restrictions must not interrupt the signed-in session.
    }
  }, fireImmediately: true);
}
