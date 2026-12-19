import 'package:flutter_firebase_boilerplate/core/widgets/development_note.dart';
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
  Future<void> signInWithGoogle() async {
    calls++;
  }
}

void main() {
  testWidgets(
    'De Google-knop start de aanmelding op het inlogscherm',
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
            builder: DevelopmentNote.wrap,
            theme: AppTheme.light,
            locale: const Locale('nl'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const LoginScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.image(const AssetImage('assets/branding/watchapp.png')),
        findsOneWidget,
      );
      final logo = find.image(const AssetImage('assets/branding/watchapp.png'));
      expect(
        tester.getBottomLeft(logo).dy,
        lessThanOrEqualTo(tester.getTopLeft(find.text('Inloggen').first).dy),
      );
      final links = find.byType(TextButton);
      expect(links, findsNWidgets(2));
      expect(tester.getCenter(links.first).dy, tester.getCenter(links.last).dy);
      final button = find.widgetWithText(ElevatedButton, 'Inloggen met Google');
      expect(button, findsOneWidget);
      expect(
        tester.getBottomLeft(button).dy,
        lessThanOrEqualTo(tester.getTopLeft(links.first).dy),
      );
      if (DevelopmentNote.visible) {
        expect(
          tester.getBottomLeft(links.first).dy,
          lessThanOrEqualTo(tester.getTopLeft(find.byType(DevelopmentNote)).dy),
        );
      }
      final login = find.widgetWithText(ElevatedButton, 'Inloggen');
      expect(tester.getSize(button), tester.getSize(login));
      expect(
        find.descendant(of: button, matching: find.byType(Image)),
        findsNothing,
      );
      await tester.ensureVisible(button);
      await tester.tap(button);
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
