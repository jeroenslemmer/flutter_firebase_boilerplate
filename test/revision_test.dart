import 'dart:io';

import 'package:flutter_firebase_boilerplate/core/test_revision.dart';
import 'package:flutter_test/flutter_test.dart';

import '../tool/generate_build_info.dart';

void main() {
  test('shared revision matches the build and latest log entry', () {
    final version = buildInfoDefines([]).first.split('=').last;
    final parts = version.split('+');
    expect(testRevision.split('.').first, parts.last);
    final latest = File('docs/testrevisies.md')
        .readAsLinesSync()
        .firstWhere((line) => RegExp(r'^\| \d').hasMatch(line));
    expect(latest, startsWith('| ${parts.first} | $testRevision |'));
    expect(
      () => buildInfoDefines(['--build-number=invalid']),
      throwsFormatException,
    );
  });
}
