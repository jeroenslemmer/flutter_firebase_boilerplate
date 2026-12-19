import 'package:flutter_firebase_boilerplate/core/widgets/test_button.dart';
import 'package:flutter_firebase_boilerplate/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('issue instructions expand independently on a narrow screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('nl'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                IssueInstructions(
                  issue: (
                    title: '#17 Huisstijl',
                    setup: 'Log in.',
                    steps: [
                      (
                        number: '1',
                        action: 'Open het menu.',
                        expected: 'Het menu is effen.',
                      ),
                      (
                        number: '2',
                        action: 'Sluit het menu.',
                        expected: 'Home verschijnt.',
                      ),
                    ],
                  ),
                ),
                IssueInstructions(
                  issue: (title: '#20 Kleuren', setup: '', steps: []),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    expect(find.text('Log in.'), findsNothing);
    await tester.tap(find.text('#17 Huisstijl'));
    await tester.pumpAndSettle();
    expect(find.text('Log in.'), findsOneWidget);
    expect(find.text('1. Open het menu.'), findsOneWidget);
    expect(find.text('Verwacht resultaat'), findsNWidgets(2));
    expect(find.text('Het menu is effen.'), findsOneWidget);
    expect(find.text('Home verschijnt.'), findsOneWidget);
    await tester.ensureVisible(find.text('#20 Kleuren'));
    await tester.tap(find.text('#20 Kleuren'));
    await tester.pumpAndSettle();
    expect(find.text('Geen teststappen beschikbaar.'), findsOneWidget);
    await tester.ensureVisible(find.text('#17 Huisstijl'));
    await tester.tap(find.text('#17 Huisstijl'));
    await tester.pumpAndSettle();
    expect(find.text('Log in.'), findsNothing);
    expect(find.text('Geen teststappen beschikbaar.'), findsOneWidget);
  });
}
