import 'package:flutter_firebase_boilerplate/core/widgets/development_note.dart';
import 'package:flutter_firebase_boilerplate/core/test_revision.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_firebase_boilerplate/core/firebase/auth_service.dart';
import 'package:flutter_firebase_boilerplate/core/firebase/firestore_service.dart';
import 'package:flutter_firebase_boilerplate/core/models/app_user.dart';
import 'package:flutter_firebase_boilerplate/core/preferences/preferences_provider.dart';
import 'package:flutter_firebase_boilerplate/core/preferences/preferences_service.dart';
import 'package:flutter_firebase_boilerplate/features/auth/auth_provider.dart';
import 'package:flutter_firebase_boilerplate/features/auth/login_screen.dart';
import 'package:flutter_firebase_boilerplate/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Auth extends Fake implements AuthService {
  bool failReset = false;

  @override
  Stream<AppUser?> get appUserChanges => Stream.fromIterable([
    const AppUser(uid: '1', email: 'first@example.test'),
    null,
  ]);

  @override
  Future<void> sendPasswordResetEmail(
    String email, {
    required String languageCode,
  }) async {
    if (failReset) throw Exception();
  }
}

class _Firestore extends Fake implements FirestoreService {}

void main() {
  late SharedPreferences prefs;
  late _Auth auth;
  late ProviderContainer container;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    auth = _Auth();
    container = ProviderContainer(
      overrides: [
        authServiceProvider.overrideWithValue(auth),
        firestoreServiceProvider.overrideWithValue(_Firestore()),
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
    );
    addTearDown(container.dispose);
  });

  test(
    'sign-out retains the last signed-in email after reloading storage',
    () async {
      container.listen(authStateProvider, (_, _) {});
      await pumpEventQueue();
      expect(container.read(authStateProvider).requireValue, isNull);
      await prefs.reload();
      expect(PreferencesService(prefs).lastEmail, 'first@example.test');
    },
  );

  test('failed reset leaves the previous address unchanged', () async {
    final service = PreferencesService(prefs);
    await service.saveLastEmail('first@example.test');
    auth.failReset = true;
    await expectLater(
      container
          .read(authControllerProvider)
          .sendPasswordResetEmail('other@example.test', languageCode: 'en'),
      throwsException,
    );
    expect(service.lastEmail, 'first@example.test');
  });

  Future<void> showLogin(WidgetTester tester) async {
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          builder: DevelopmentNote.wrap,
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: LoginScreen(),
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
  }

  testWidgets(
    'empty on first use, then remembers the submitted reset address',
    (tester) async {
      await showLogin(tester);
      final field = find.byType(EditableText).first;
      expect(tester.widget<EditableText>(field).controller.text, isEmpty);
      await tester.enterText(field, 'typed@example.test');
      final note = find.byType(DevelopmentNote);
      final before = DevelopmentNote.visible ? tester.getCenter(note) : null;
      await tester.tap(find.text('Forgot password?'));
      await tester.pumpAndSettle();
      if (before != null) {
        expect(note, findsOneWidget);
        expect(tester.getCenter(note), before);
      }
      expect(find.text('typed@example.test'), findsOneWidget);
      await tester.enterText(field, ' new@example.test ');
      await tester.tap(find.text('Send reset link'));
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.text('new@example.test'), findsOneWidget);
      expect(PreferencesService(prefs).lastEmail, 'new@example.test');
    },
  );

  testWidgets('prefills login and recovery without filling the password', (
    tester,
  ) async {
    await PreferencesService(prefs).saveLastEmail('first@example.test');
    await showLogin(tester);
    expect(find.text('first@example.test'), findsOneWidget);
    expect(
      tester
          .widget<EditableText>(find.byType(EditableText).last)
          .controller
          .text,
      isEmpty,
    );
    await tester.enterText(find.byType(EditableText).first, '');
    await tester.tap(find.text('Forgot password?'));
    await tester.pumpAndSettle();
    expect(find.text('first@example.test'), findsOneWidget);
  });

  test('only remembered web addresses use the recovery email hint', () {
    for (final web in [true, false]) {
      for (final remembered in [true, false]) {
        expect(
          loginEmailHints(web: web, remembered: remembered),
          web && remembered
              ? [AutofillHints.email]
              : [AutofillHints.username, AutofillHints.email],
        );
      }
    }
  });

  testWidgets(
    'a cleared login stays editable and a fresh login restores the address',
    (tester) async {
      await PreferencesService(prefs).saveLastEmail('first@example.test');
      await showLogin(tester);
      final field = find.byType(EditableText).first;
      await tester.enterText(field, '');
      await tester.tap(find.text('Forgot password?'));
      await tester.pumpAndSettle();
      expect(find.text('first@example.test'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(tester.widget<EditableText>(field).controller.text, isEmpty);
      await tester.pumpWidget(const SizedBox.shrink());
      await prefs.reload();
      await showLogin(tester);
      expect(
        tester.widget<EditableText>(field).controller.text,
        'first@example.test',
      );
      expect(
        tester
            .widget<EditableText>(find.byType(EditableText).last)
            .controller
            .text,
        isEmpty,
      );
    },
  );
}
