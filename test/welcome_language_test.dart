import 'dart:async';

import 'package:flutter_firebase_boilerplate/core/models/user_profile.dart';
import 'package:flutter_firebase_boilerplate/core/preferences/app_locale.dart';
import 'package:flutter_firebase_boilerplate/core/preferences/preferences_provider.dart';
import 'package:flutter_firebase_boilerplate/features/auth/user_profile_provider.dart';
import 'package:flutter_firebase_boilerplate/features/auth/welcome_screen.dart';
import 'package:flutter_firebase_boilerplate/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets(
    'Welcome remembers all profile languages after logout and restart',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final profiles = StreamController<UserProfile?>();
      addTearDown(profiles.close);
      ProviderContainer start(Stream<UserProfile?> stream) {
        final c = ProviderContainer(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            userProfileProvider.overrideWith((ref) => stream),
          ],
        );
        addTearDown(c.dispose);
        rememberAppLanguage(c);
        return c;
      }

      final c = start(profiles.stream);
      expect(c.read(appLocaleProvider), const Locale('nl'));
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: c,
          child: Consumer(
            builder: (context, ref, child) => MaterialApp(
              locale: ref.watch(appLocaleProvider),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              home: const WelcomeScreen(),
            ),
          ),
        ),
      );
      for (final locale in AppLocalizations.supportedLocales) {
        profiles.add(UserProfile(uid: 'test', language: locale.languageCode));
        await tester.pumpAndSettle();
        expect(c.read(appLocaleProvider), locale);
        profiles.add(null);
        await tester.pumpAndSettle();
        final strings = lookupAppLocalizations(locale);
        for (final label in [
          strings.welcome,
          strings.login,
          strings.newAccount,
        ]) {
          expect(find.text(label), findsOneWidget);
        }
        await prefs.reload();
        final restarted = start(Stream.value(null));
        expect(restarted.read(appLocaleProvider), locale);
      }
    },
  );
}
