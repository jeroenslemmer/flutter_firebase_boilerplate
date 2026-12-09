import 'package:flutter/foundation.dart';

class BuildInfo {
  static const version = String.fromEnvironment('APP_BUILD_VERSION');
  static const utcBuildDate = String.fromEnvironment('APP_BUILD_DATE');
  static const gitBranch = String.fromEnvironment('APP_BUILD_BRANCH');
  static const gitCommit = String.fromEnvironment('APP_BUILD_COMMIT');

  static String get versionName => version.split('+').first;
  static String? get buildNumber => version.split('+').elementAtOrNull(1);

  static String get platform => kIsWeb ? 'web' : defaultTargetPlatform.name;

  static String? get formattedBuildDate {
    final date = DateTime.tryParse(utcBuildDate)?.toLocal();
    if (date == null) return null;

    String twoDigits(int value) => value.toString().padLeft(2, '0');
    final year = date.year.toString().padLeft(4, '0');
    return '${twoDigits(date.day)}-${twoDigits(date.month)}-$year '
        '${twoDigits(date.hour)}:${twoDigits(date.minute)}';
  }
}
