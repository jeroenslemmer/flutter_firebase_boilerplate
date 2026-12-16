import 'package:flutter_firebase_boilerplate/core/widgets/development_note.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_firebase_boilerplate/core/test_revision.dart';
import 'package:flutter_firebase_boilerplate/core/models/app_user.dart';
import 'package:flutter_firebase_boilerplate/core/preferences/preferences_provider.dart';
import 'package:flutter_firebase_boilerplate/features/auth/auth_provider.dart';
import 'package:flutter_firebase_boilerplate/features/auth/user_profile_provider.dart';
import 'package:flutter_firebase_boilerplate/features/shell/app_shell.dart';
import 'package:flutter_firebase_boilerplate/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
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
      find.text('$testRevision · $activeWork'),
      DevelopmentNote.enabled &&
              activeWork.isNotEmpty &&
              !testRevision.endsWith('.000')
          ? findsOneWidget
          : findsNothing,
    );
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
    expect(find.text('Base App'), findsOneWidget);
    expect(find.text('Platform: $platform'), findsOneWidget);
    expect(
      find.text('Branch: $branch'),
      branch.isEmpty ? findsNothing : findsOneWidget,
    );
    const version = String.fromEnvironment('APP_BUILD_VERSION');
    const buildDate = String.fromEnvironment('APP_BUILD_DATE');
    final versionParts = version.split('+');
    const commit = String.fromEnvironment('APP_BUILD_COMMIT');
    expect(
      find.text('Versie: ${versionParts.first}'),
      version.isEmpty ? findsNothing : findsOneWidget,
    );
    expect(find.text('Buildnummer: $testRevision'), findsOneWidget);
    expect(
      find.text('Commit: $commit'),
      commit.isEmpty ? findsNothing : findsOneWidget,
    );
    expect(
      find.textContaining(RegExp(r'^Gebouwd: \d{2}-\d{2}-\d{4} \d{2}:\d{2}$')),
      buildDate.isEmpty ? findsNothing : findsOneWidget,
    );
  });
}
