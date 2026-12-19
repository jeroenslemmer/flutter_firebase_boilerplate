import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../tool/generate_build_info.dart';

void main() {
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
