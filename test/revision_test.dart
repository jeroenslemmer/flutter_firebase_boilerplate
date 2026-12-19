import 'dart:convert';

import 'package:flutter_firebase_boilerplate/core/test_issues.dart';

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../tool/generate_build_info.dart';

void main() {
  Map<String, dynamic> item(
    int id, {
    String state = 'In ontwikkeling',
    String? scope,
    String web = '⬜',
  }) => {
    'number': id,
    'title': 'Taalkeuze',
    'labels': [state, ?scope],
    'body':
        '| Web | $web | 🔄 |\r\n| macOS | ✅ J | ⬜ |\n| iOS | 🔄 | ➖ |\n| Android | ❌ R | ✅ R |',
  };
  List<String> select(
    List<Map<String, dynamic>> rows,
    String platform, {
    bool acceptance = false,
    bool apple = false,
    bool preview = false,
  }) {
    final snapshot = issueSnapshot(rows, acceptance: acceptance);
    return testIssuesFor(
      base64Url.encode(utf8.encode(jsonEncode(snapshot))),
      platform: platform,
      appleLogin: apple,
      preview: preview,
    ).map((issue) => issue.title).toList();
  }

  test('development lists every open platform test, including failures and retests', () {
    final rows = [
      for (int i = 21; i >= 14; i--) item(i),
      item(8),
      item(25, state: 'Nieuw'),
      item(26, state: 'Goedgekeurd'),
      item(28, web: '➖'),
    ];
    final web = select(rows, 'web');
    expect(web, hasLength(9));
    expect(web.first, '⬜ #8 Taalkeuze');
    expect(web, contains('⬜ #17 Taalkeuze'));
    expect(select(rows, 'macos'), isEmpty);
    expect(select([item(14)], 'ios'), ['🔄 #14 Taalkeuze']);
    expect(select([item(14)], 'android'), ['❌ #14 Taalkeuze']);
  });
  test('acceptance uses only offered issues and the A column', () {
    final rows = [item(1), item(2, state: 'Te accepteren', web: '✅ J')];
    expect(select(rows, 'web', acceptance: true), ['🔄 #2 Taalkeuze']);
    expect(select(rows, 'macos', acceptance: true), ['⬜ #2 Taalkeuze']);
    expect(select(rows, 'ios', acceptance: true), isEmpty);
    expect(select(rows, 'android', acceptance: true), isEmpty);
    expect(select(rows, 'web'), ['⬜ #1 Taalkeuze']);
  });
  test(
    'feature scope follows the actual build, independent of issue number',
    () {
      final rows = [
        item(91, scope: 'test:beheer'),
        item(92, scope: 'test:apple-login'),
        item(93, scope: 'test:webpreview'),
      ];
      expect(select(rows, 'web'), isEmpty);
      expect(select(rows, 'web', preview: true), ['⬜ #93 Taalkeuze']);
      expect(select(rows, 'ios', preview: true, apple: true), [
        '🔄 #92 Taalkeuze',
      ]);
    },
  );

  test('only imports setup and complete step pairs before the matrix', () {
    const body = r'''## Doel
Interne context
**Vooraf** — Gebruik een testaccount.
## Teststappen

| Stap | Handeling | Verwacht resultaat |
|---|---|---|
| 1 | Kies Licht \| Donker | De modus verandert. |
| 2 | Herstart | De keuze blijft. |

## Teststand
| Web | ❌ J | ✅ R |
## Historie
| 3 | Verouderd | Geheim |
''';
    final data = instructions(body.replaceAll('\n', '\r\n'));
    expect(data, {
      'setup': 'Gebruik een testaccount.',
      'steps': [
        ['1', 'Kies Licht | Donker', 'De modus verandert.'],
        ['2', 'Herstart', 'De keuze blijft.'],
      ],
    });
    expect(instructions(body.replaceFirst('De keuze blijft.', '')), isEmpty);
    expect(instructions('## Teststand\n$body'), isEmpty);
  });

  test('preview metadata preserves base64 padding', () {
    expect(buildMetadata(['--dart-define=APP_ISSUES=W10=']), {
      'APP_ISSUES': 'W10=',
    });
  });
  test('publication uses pubspec without Git or issue data', () {
    final version = RegExp(
      r'^version: (.+)$',
      multiLine: true,
    ).firstMatch(File('pubspec.yaml').readAsStringSync())![1];
    final args = buildInfoDefines(['--release'], environment: {});
    expect(args, contains('--dart-define=APP_BUILD_VERSION=$version'));
    expect(args, contains('--dart-define=APP_BUILD_KIND=publication'));
    expect(args, hasLength(3));
    expect(
      () => buildInfoDefines(['--build-number=invalid']),
      throwsFormatException,
    );
    expect(
      () => buildInfoDefines([], environment: {'APP_BUILD_KIND': 'typo'}),
      throwsFormatException,
    );
  });
}
