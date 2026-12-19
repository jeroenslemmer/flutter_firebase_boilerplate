import 'package:flutter_firebase_boilerplate/core/preferences/preferences_provider.dart';
import 'package:flutter_firebase_boilerplate/features/auth/auth_controller.dart';
import 'package:flutter_firebase_boilerplate/features/auth/auth_provider.dart';
import 'package:flutter_firebase_boilerplate/features/auth/login_screen.dart';
import 'package:flutter_firebase_boilerplate/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_firebase_boilerplate/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Controller extends Fake implements AuthController {
  int calls = 0;

  @override
  Future<void> signInWithApple() async {
    calls++;
  }
}

void main() {
  for (final methods in [
    <LoginMethod>{},
    {LoginMethod.apple},
    {LoginMethod.google},
    {LoginMethod.email},
  ]) {
    testWidgets('Zichtbare opties voor $methods', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
          child: MaterialApp(
            locale: const Locale('nl'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: LoginScreen(methods: methods),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final email = methods.contains(LoginMethod.email);
      expect(find.byType(ElevatedButton), findsNWidgets(methods.length));
      expect(find.byType(EditableText), findsNWidgets(email ? 2 : 0));
      expect(
        find.text('Wachtwoord vergeten?'),
        email ? findsOneWidget : findsNothing,
      );
      expect(
        find.text('Nieuw account maken'),
        email ? findsOneWidget : findsNothing,
      );
      expect(
        find.text('Inloggen met Google'),
        methods.contains(LoginMethod.google) ? findsOneWidget : findsNothing,
      );
      expect(
        find.text('Inloggen met Apple'),
        methods.contains(LoginMethod.apple) ? findsOneWidget : findsNothing,
      );
      if (methods.isEmpty) {
        expect(
          find.text('Deze inlogmethode is nog niet beschikbaar.'),
          findsOneWidget,
        );
      }
    });
  }

  testWidgets(
    'Apple-login werkt als tekstknop op alle platforms',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final controller = _Controller();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            authControllerProvider.overrideWithValue(controller),
          ],
          child: MaterialApp(
            theme: AppTheme.light,
            locale: const Locale('nl'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: LoginScreen(methods: LoginMethod.values.toSet()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final apple = find.text('Inloggen met Apple');
      expect(apple, findsOneWidget);
      expect(find.byIcon(Icons.apple), findsNothing);
      final buttons = find.byType(ElevatedButton);
      expect(buttons, findsNWidgets(3));
      expect(tester.getSize(buttons.at(2)), tester.getSize(buttons.first));
      expect(tester.getSize(buttons.at(1)), tester.getSize(buttons.first));
      expect(
        tester.getCenter(apple).dy,
        greaterThan(tester.getCenter(find.text('Inloggen met Google')).dy),
      );
      await tester.ensureVisible(apple);
      await tester.tap(apple);
      await tester.pumpAndSettle();
      expect(controller.calls, 1);
    },
    variant: TargetPlatformVariant(<TargetPlatform>{
      TargetPlatform.iOS,
      TargetPlatform.macOS,
      TargetPlatform.android,
    }),
  );
}
