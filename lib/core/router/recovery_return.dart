import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Configuration must match the native URL registrations and Firebase domains.
abstract final class RecoveryReturn {
  static const origin = String.fromEnvironment(
    'EMAIL_ACTION_ORIGIN',
    defaultValue: 'https://base-app-f5a6e.web.app',
  );
  static const scheme = String.fromEnvironment(
    'NATIVE_RETURN_SCHEME',
    defaultValue: 'baseapp-f5a6e',
  );
  static const _targets = {'android', 'ios', 'macos'};
  static const _requestKey = 'passwordRecoveryReturnRequest';

  static String? get currentTarget {
    if (kIsWeb) return null;
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => 'android',
      TargetPlatform.iOS => 'ios',
      TargetPlatform.macOS => 'macos',
      _ => null,
    };
  }

  static Uri get loginUri => Uri(scheme: scheme, host: 'auth', path: '/login');

  static Uri continueUri(String target) {
    if (!_targets.contains(target)) throw ArgumentError.value(target);
    return Uri.parse(origin)
        .replace(path: '/auth/return', queryParameters: {'target': target});
  }

  /// Never launch an address supplied in the email. Only a known marker is read.
  static String? targetFromContinueUrl(String? value) {
    final uri = value == null ? null : Uri.tryParse(value);
    final trusted = Uri.parse(origin);
    if (uri == null ||
        uri.scheme != 'https' ||
        !uri.hasAuthority ||
        uri.host.isEmpty ||
        uri.origin != trusted.origin ||
        uri.userInfo.isNotEmpty ||
        uri.path != '/auth/return' ||
        uri.hasFragment ||
        uri.queryParametersAll.length != 1) {
      return null;
    }
    final targets = uri.queryParametersAll['target'];
    return targets?.length == 1 && _targets.contains(targets!.single)
        ? targets.single
        : null;
  }

  static bool isLoginLink(Uri uri) => uri.toString() == loginUri.toString();

  // Local account matching only. This digest is not an authentication token.
  static String _digest(String salt, String? uid) =>
      sha256.convert(utf8.encode(jsonEncode([salt, uid]))).toString();

  /// The public link alone must not log an unrelated signed-in account out.
  static Future<void> rememberRequest(
    SharedPreferences prefs,
    String? uid, {
    DateTime? now,
  }) async {
    final random = Random.secure();
    final salt = base64Url.encode(
      List.generate(16, (_) => random.nextInt(256)),
    );
    await prefs.setStringList(_requestKey, [
      salt,
      _digest(salt, uid),
      (now ?? DateTime.now()).millisecondsSinceEpoch.toString(),
    ]);
  }

  static Future<bool> consumeRequest(
    SharedPreferences prefs,
    String? uid, {
    DateTime? now,
  }) async {
    final request = prefs.getStringList(_requestKey);
    if (request == null) return false;
    await prefs.remove(_requestKey);
    if (request.length != 3 || request[1] != _digest(request.first, uid)) {
      return false;
    }
    final timestamp = int.tryParse(request.last);
    if (timestamp == null) return false;
    final age = (now ?? DateTime.now()).millisecondsSinceEpoch - timestamp;
    return age >= 0 && age <= const Duration(hours: 1).inMilliseconds;
  }
}
