import 'package:flutter_firebase_boilerplate/core/build_info.dart';
import 'package:flutter_firebase_boilerplate/core/firebase/firestore_service.dart';
import 'package:flutter_firebase_boilerplate/core/models/user_profile.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_firebase_boilerplate/core/models/app_user.dart';
import 'package:flutter_firebase_boilerplate/core/preferences/preferences_provider.dart';
import 'package:flutter_firebase_boilerplate/features/auth/auth_provider.dart';
import 'package:flutter_firebase_boilerplate/features/auth/user_profile_provider.dart';
import 'package:flutter_firebase_boilerplate/features/shell/app_shell.dart';
import 'package:flutter_firebase_boilerplate/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Languages extends Fake implements FirestoreService {
  final saved = <String>[];
  @override
  Future<void> updateUserLanguage(String uid, String language) async {
    saved.add('$uid/$language');
  }
}

void main() {
  testWidgets(
    'Home shows the WatchApp background behind the welcome text',
    (tester) async {
      tester.view.physicalSize = const Size(360, 740);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      SharedPreferences.setMockInitialValues({});
      final preferences = await SharedPreferences.getInstance();

      const email = 'tester@example.test';
      final languages = _Languages();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authStateProvider.overrideWith(
              (ref) => Stream.value(
                const AppUser(uid: 'tester', email: email, displayName: 'Alex'),
              ),
            ),
            userProfileProvider.overrideWith(
              (ref) => Stream.value(UserProfile(uid: 'tester')),
            ),
            firestoreServiceProvider.overrideWithValue(languages),
            sharedPreferencesProvider.overrideWithValue(preferences),
          ],
          child: const MaterialApp(
            locale: Locale('nl'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: AppShell(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Alex'), findsOneWidget);
      expect(find.text('tester'), findsNothing);
      final logo = find.image(const AssetImage('assets/branding/watchapp.png'));
      expect(logo, findsOneWidget);
      final mask = find.ancestor(of: logo, matching: find.byType(ShaderMask));
      expect(tester.widget<ShaderMask>(mask).blendMode, BlendMode.dstIn);
      expect(tester.getSize(mask).width, 360);
      expect(
        tester.getBottomLeft(logo).dy,
        lessThanOrEqualTo(tester.getTopLeft(find.text('Welkom')).dy),
      );
      tester.view.physicalSize = const Size(840, 360);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('Welkom'), findsOneWidget);
      tester.view.physicalSize = const Size(360, 740);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Menu'));
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: find.byType(Drawer), matching: find.byType(Image)),
        findsNothing,
      );
      expect(find.text('Thema').hitTestable(), findsNothing);
      await tester.tap(find.text('Instellingen').hitTestable());
      await tester.pumpAndSettle();
      expect(find.text('Donker').hitTestable(), findsNothing);
      await tester.tap(find.text('App-taal'));
      await tester.pumpAndSettle();
      expect(
        tester
            .widgetList<RadioListTile<String>>(
              find.byType(RadioListTile<String>),
            )
            .map((tile) => (tile.title! as Text).data),
        [
          'Deens',
          'Duits',
          'Engels',
          'Frans',
          'Italiaans',
          'Nederlands',
          'Noors',
          'Pools',
          'Portugees',
          'Spaans',
          'Zweeds',
        ],
      );
      expect(find.text('Frans').hitTestable(), findsOneWidget);
      expect(find.byType(RadioListTile<String>), findsNWidgets(11));
      for (final locale in AppLocalizations.supportedLocales) {
        final labels = await AppLocalizations.delegate.load(locale);
        expect(labels.localeName, locale.languageCode);
        expect(labels.appLanguage, isNotEmpty);
      }
      await tester.ensureVisible(find.text('Noors'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Noors'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Instellingen'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Engels'));
      await tester.pumpAndSettle();
      expect(languages.saved, ['tester/nb', 'tester/en']);
      await tester.tap(find.text('App-taal'));
      await tester.pumpAndSettle();
      final infoBefore = tester.getCenter(find.text('Info')).dy;
      await tester.tap(find.text('Thema').hitTestable());
      await tester.pumpAndSettle();
      expect(find.text('Systeem').hitTestable(), findsOneWidget);
      expect(find.text('Licht').hitTestable(), findsOneWidget);
      await tester.tap(find.text('Donker').hitTestable());
      await tester.pumpAndSettle();
      expect(preferences.getString('themeMode'), 'dark');
      expect(tester.getCenter(find.text('Info')).dy, greaterThan(infoBefore));
      await tester.tap(find.text('Thema'));
      await tester.pumpAndSettle();
      expect(find.text('Donker').hitTestable(), findsNothing);
      await tester.tap(find.text('Instellingen'));
      await tester.pumpAndSettle();
      expect(find.text('Thema').hitTestable(), findsNothing);
      await tester.tap(find.text('Profiel').hitTestable());
      await tester.pumpAndSettle();
      expect(find.text('App-taal'), findsNothing);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Home'));
      await tester.pumpAndSettle();
      expect(find.text('Welkom').hitTestable(), findsOneWidget);
    },
    variant: TargetPlatformVariant(<TargetPlatform>{
      TargetPlatform.iOS,
      TargetPlatform.android,
      TargetPlatform.macOS,
    }),
  );

  testWidgets('Info opens from the main menu below Settings', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();

    const email = 'tester@example.test';
    const branch = String.fromEnvironment('APP_BUILD_BRANCH');
    final platform = kIsWeb ? 'web' : defaultTargetPlatform.name;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authStateProvider.overrideWith(
            (ref) => Stream.value(const AppUser(uid: 'tester', email: email)),
          ),
          userProfileProvider.overrideWith((ref) => Stream.value(null)),
          sharedPreferencesProvider.overrideWithValue(preferences),
        ],
        child: const MaterialApp(
          locale: Locale('nl'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: AppShell(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Test'),
      BuildInfo.testing ? findsOneWidget : findsNothing,
    );
    if (BuildInfo.testing) {
      await tester.tap(find.text('Test'));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      await tester.tap(find.byType(CloseButton));
      await tester.pumpAndSettle();
    }
    expect(find.text(email), findsNothing);
    expect(find.textContaining('Versie:'), findsNothing);
    expect(find.text('Platform: $platform'), findsNothing);

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();

    final settings = find.text('Instellingen').hitTestable();
    final info = find.text('Info').hitTestable();
    expect(
      tester.getTopLeft(info).dy,
      greaterThan(tester.getTopLeft(settings).dy),
    );

    await tester.tap(info);
    await tester.pumpAndSettle();

    expect(find.byType(AboutDialog), findsOneWidget);
    expect(find.text('WatchApp'), findsOneWidget);
    expect(find.text('Platform: $platform'), findsOneWidget);
    expect(
      find.text('Branch: $branch'),
      !BuildInfo.testing || branch.isEmpty ? findsNothing : findsOneWidget,
    );
    const version = String.fromEnvironment('APP_BUILD_VERSION');
    const buildDate = String.fromEnvironment('APP_BUILD_DATE');
    final versionParts = version.split('+');
    const commit = String.fromEnvironment('APP_BUILD_COMMIT');
    expect(
      find.text('Versie: ${versionParts.first}'),
      version.isEmpty ? findsNothing : findsOneWidget,
    );
    expect(find.text('Buildnummer: ${BuildInfo.buildNumber}'), findsOneWidget);
    expect(
      find.text('Commit: ${BuildInfo.commitLabel}'),
      !BuildInfo.testing || commit.isEmpty ? findsNothing : findsOneWidget,
    );
    expect(
      find.textContaining(RegExp(r'^Gebouwd: \d{2}-\d{2}-\d{4} \d{2}:\d{2}$')),
      buildDate.isEmpty ? findsNothing : findsOneWidget,
    );
  });
}
