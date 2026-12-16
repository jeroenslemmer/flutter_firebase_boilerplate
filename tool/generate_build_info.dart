import 'dart:io';

import 'package:flutter_firebase_boilerplate/core/test_revision.dart';

List<String> buildInfoDefines(List<String> options) {
  final pubspec = File('pubspec.yaml').readAsStringSync();
  final version = RegExp(
    r'^version:\s*([^\s#]+)',
    multiLine: true,
  ).firstMatch(pubspec)!.group(1)!.split('+');
  final buildName = _option(options, '--build-name') ?? version.first;
  final buildNumber = version.elementAtOrNull(1);
  if (!RegExp(r'^\d+\.\d{3,}$').hasMatch(testRevision) ||
      testRevision.split('.').first != buildNumber) {
    throw const FormatException(
      'Match lib/core/test_revision.dart to pubspec.yaml (e.g. 3.001).',
    );
  }
  final requestedBuildNumber = _option(options, '--build-number');
  if (requestedBuildNumber != null && requestedBuildNumber != buildNumber) {
    throw const FormatException(
      'Set the shared build number in pubspec.yaml for all platforms.',
    );
  }
  final buildVersion = buildNumber == null
      ? buildName
      : '$buildName+$buildNumber';

  return [
    '--dart-define=APP_BUILD_VERSION=$buildVersion',
    '--dart-define=APP_BUILD_DATE=${DateTime.now().toUtc().toIso8601String()}',
    '--dart-define=APP_BUILD_BRANCH=${_git(['branch', '--show-current'])}',
    '--dart-define=APP_BUILD_COMMIT=${_git(['rev-parse', '--short', 'HEAD'])}',
  ];
}

String? _option(List<String> options, String name) {
  for (var index = options.length - 1; index >= 0; index--) {
    final option = options[index];
    if (option.startsWith('$name=')) {
      return option.substring(name.length + 1);
    }
    if (option == name && index + 1 < options.length) {
      return options[index + 1];
    }
  }
  return null;
}

String _git(List<String> args) {
  final result = Process.runSync('git', args);
  final value = result.stdout.toString().trim();
  return result.exitCode == 0 ? value : '';
}
