import 'package:flutter_firebase_boilerplate/core/theme/app_theme.dart';
import 'package:flutter_firebase_boilerplate/core/widgets/watchapp_background.dart';
import 'package:flutter_firebase_boilerplate/core/preferences/preferences_provider.dart';
import 'package:flutter_firebase_boilerplate/features/auth/user_profile_provider.dart';
import 'package:flutter_firebase_boilerplate/features/settings/settings_screen.dart';
import 'package:flutter_firebase_boilerplate/features/settings/device/device_settings_controller_provider.dart';
import 'package:flutter_firebase_boilerplate/features/settings/device/device_settings_provider.dart';
import 'package:flutter_firebase_boilerplate/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  for (final platform in [
    TargetPlatform.android,
    TargetPlatform.iOS,
    TargetPlatform.macOS,
  ]) {
    testWidgets('Palette selection and restart on $platform', (tester) async {
      SharedPreferences.setMockInitialValues({'themeMode': 'dark'});
      final prefs = await SharedPreferences.getInstance();
      ProviderContainer create() => ProviderContainer(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          userProfileProvider.overrideWith((ref) => Stream.value(null)),
        ],
      );
      final container = create();
      addTearDown(container.dispose);
      await container.read(deviceSettingsControllerProvider).loadSettings();
      expect(
        container.read(deviceSettingsProvider).palette,
        AppPalette.classic,
      );
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: Consumer(
            builder: (context, ref, child) {
              final palette = ref.watch(deviceSettingsProvider).palette;
              return MaterialApp(
                theme: AppTheme.build(
                  palette,
                  Brightness.dark,
                ).copyWith(platform: platform),
                locale: const Locale('nl'),
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                home: const Scaffold(
                  body: SizedBox(width: 300, child: ListViewWrapper()),
                ),
              );
            },
          ),
        ),
      );
      for (final title in [
        'Instellingen',
        'Kleurenschema',
        'Oceaan',
        'Bos',
        'Lavendel',
        'Koraal',
        'Klassiek',
        'Bos',
      ]) {
        await tester.ensureVisible(find.text(title));
        await tester.tap(find.text(title));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
      expect(
        watchAppHeader(tester.element(find.byType(SettingsMenu))),
        AppPalette.forest.header,
      );
      final fresh = create();
      addTearDown(fresh.dispose);
      await fresh.read(deviceSettingsControllerProvider).loadSettings();
      expect(fresh.read(deviceSettingsProvider).palette, AppPalette.forest);
      expect(fresh.read(deviceSettingsProvider).themeMode.name, 'dark');
    });
  }
  test('Five distinct palettes in both modes', () {
    for (final brightness in Brightness.values) {
      expect(
        AppPalette.values.map((p) => p.scheme(brightness).primary).toSet(),
        hasLength(5),
      );
    }
  });
}

class ListViewWrapper extends StatelessWidget {
  const ListViewWrapper({super.key});
  @override
  Widget build(BuildContext context) =>
      ListView(children: const [SettingsMenu()]);
}
