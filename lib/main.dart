import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_links/app_links.dart';

import 'core/firebase/firebase_service.dart';
import 'core/router/app_router.dart';
import 'core/router/url_strategy.dart';
import 'core/router/recovery_return.dart';
import 'core/router/native_recovery_listener.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/user_profile_provider.dart';
import 'l10n/app_localizations.dart';

import 'features/settings/device/device_settings.dart';
import 'features/settings/device/device_settings_provider.dart';
import 'features/settings/device/device_settings_controller_provider.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'core/preferences/preferences_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureUrlStrategy();
  final nativeLinks = RecoveryReturn.currentTarget == null ? null : AppLinks();

  await FirebaseService.init();

  final prefs = await SharedPreferences.getInstance();

  final container = ProviderContainer(
    retry: (_, _) => null,
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
  );

  await container.read(deviceSettingsControllerProvider).loadSettings();

  Widget app = const MyApp();
  if (nativeLinks != null) {
    app = NativeRecoveryListener(
      links: nativeLinks,
      preferences: prefs,
      child: app,
    );
  }
  runApp(UncontrolledProviderScope(container: container, child: app));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(deviceSettingsProvider);
    final profile = ref.watch(userProfileProvider).value;

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,

      theme: AppTheme.light,
      darkTheme: AppTheme.dark,

      locale: Locale(switch (profile?.language) {
        'en' => 'en',
        'fr' => 'fr',
        _ => 'nl',
      }),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,

      themeMode: switch (settings.themeMode) {
        AppThemeMode.light => ThemeMode.light,
        AppThemeMode.dark => ThemeMode.dark,
        AppThemeMode.system => ThemeMode.system,
      },

      routerConfig: appRouter,
    );
  }
}
