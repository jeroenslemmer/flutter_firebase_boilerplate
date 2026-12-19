import 'package:flutter_firebase_boilerplate/core/build_info.dart';
import 'package:flutter_firebase_boilerplate/core/preferences/preferences_provider.dart';
import 'package:flutter_firebase_boilerplate/core/router/app_router.dart';
import 'package:flutter_firebase_boilerplate/core/theme/app_theme.dart';
import 'package:flutter_firebase_boilerplate/features/auth/login_screen.dart';
import 'package:flutter_firebase_boilerplate/features/auth/register_screen.dart';
import 'package:flutter_firebase_boilerplate/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('Routes preserve sessions, verification and email recovery', () {
    String? target(String path, {bool signedIn = false, bool verify = false}) =>
        authRedirect(path, loggedIn: signedIn, requiresVerification: verify);
    for (final path in ['/', '/login', '/register']) {
      expect(target(path), isNull);
      expect(target(path, signedIn: true), '/home');
      expect(target(path, signedIn: true, verify: true), '/verify-email');
    }
    expect(target('/home'), '/');
    expect(target('/home', signedIn: true), isNull);
    expect(target('/auth/action'), isNull);
    expect(target('/auth/action', signedIn: true, verify: true), isNull);
    expect(target('/verify-email', signedIn: true), '/home');
  });
  testWidgets(
    'Signed-out welcome opens login and registration and supports back',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final router = GoRouter(
        initialLocation: '/',
        routes: appRoutes,
        redirect: (context, state) => authRedirect(
          state.matchedLocation,
          loggedIn: false,
          requiresVerification: false,
        ),
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
          child: MaterialApp.router(
            theme: AppTheme.light,
            locale: const Locale('nl'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();
      Future<void> checkTestDialog() async {
        if (!BuildInfo.testing) {
          expect(find.text('Test'), findsNothing);
          return;
        }
        await tester.tap(find.text('Test'));
        await tester.pumpAndSettle();
        expect(find.byType(AlertDialog), findsOneWidget);
        expect(
          find.text('Buildnummer: ${BuildInfo.buildNumber}'),
          findsOneWidget,
        );
        for (final issue in BuildInfo.issues) {
          expect(find.text(issue.title), findsOneWidget);
        }
        for (final issue in BuildInfo.issues.take(1)) {
          if (issue.steps.isEmpty) continue;
          await tester.tap(find.text(issue.title));
          await tester.pumpAndSettle();
          expect(find.text(issue.steps.first.expected), findsOneWidget);
          await tester.ensureVisible(find.text(issue.steps.last.expected));
          await tester.pumpAndSettle();
          expect(find.byType(CloseButton).hitTestable(), findsOneWidget);
          await tester.ensureVisible(find.text(issue.title));
          await tester.pumpAndSettle();
          await tester.tap(find.text(issue.title));
          await tester.pumpAndSettle();
          expect(find.text(issue.steps.first.expected), findsNothing);
        }
        if (BuildInfo.local) {
          expect(find.textContaining('+ lokaal'), findsOneWidget);
        }
        await tester.tap(find.byType(CloseButton));
        await tester.pumpAndSettle();
        expect(find.byType(AlertDialog), findsNothing);
      }

      await checkTestDialog();
      final logo = find.image(const AssetImage('assets/branding/watchapp.png'));
      expect(
        tester.getBottomLeft(find.text('WatchApp')).dy,
        lessThanOrEqualTo(tester.getTopLeft(logo).dy),
      );
      expect(tester.getSize(logo).height, closeTo(600 * .48 * .85, .01));
      expect(
        tester.getBottomLeft(logo).dy,
        lessThanOrEqualTo(tester.getTopLeft(find.text('Welkom')).dy),
      );
      expect(find.text('Welkom'), findsOneWidget);
      expect(find.byType(ElevatedButton), findsNWidgets(2));
      final buttons = find.byType(ElevatedButton);
      expect(tester.getSize(buttons.first).width, lessThanOrEqualTo(260));
      expect(tester.getSize(buttons.first).height, greaterThanOrEqualTo(48));
      expect(tester.getBottomLeft(buttons.last).dy, closeTo(600 - 24, 1));
      expect(tester.getTopLeft(find.text('WatchApp')).dy, greaterThan(44));
      await tester.tap(find.text('Inloggen'));
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
      await checkTestDialog();
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Nieuw account'));
      await tester.pumpAndSettle();
      expect(find.byType(RegisterScreen), findsOneWidget);
      expect(find.byType(EditableText), findsNWidgets(3));
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(find.text('Welkom'), findsOneWidget);
    },
  );
}
