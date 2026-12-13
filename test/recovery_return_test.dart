import 'package:flutter_firebase_boilerplate/core/router/recovery_return.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('accepts only the configured HTTPS origin and fixed return path', () {
    for (final target in ['ios', 'android', 'macos']) {
      expect(
        RecoveryReturn.targetFromContinueUrl(
          RecoveryReturn.continueUri(target).toString(),
        ),
        target,
      );
    }
    for (final value in [
      null,
      'https:broken',
      'javascript:alert(1)',
      'baseapp-f5a6e://auth/login',
      'https://attacker.example/auth/return?target=ios',
      '${RecoveryReturn.origin}.attacker.example/auth/return?target=ios',
      '${RecoveryReturn.origin}/auth/return?target=ios&target=android',
      '${RecoveryReturn.origin}/auth/return?target=ios&url=https://evil.example',
      '${RecoveryReturn.origin}/login?target=ios',
      '${RecoveryReturn.origin}/auth/return?target=windows',
      '${RecoveryReturn.origin}/auth/return?target=ios#fragment',
    ]) {
      expect(
        RecoveryReturn.targetFromContinueUrl(value),
        isNull,
        reason: value,
      );
    }
  });

  test('accepts only the exact native login address without payload', () {
    expect(RecoveryReturn.isLoginLink(RecoveryReturn.loginUri), isTrue);
    for (final suffix in ['?oobCode=secret', '#secret', '/extra']) {
      expect(
        RecoveryReturn.isLoginLink(
          Uri.parse('${RecoveryReturn.loginUri}$suffix'),
        ),
        isFalse,
      );
    }
    expect(
      RecoveryReturn.isLoginLink(Uri.parse('https://example.com/login')),
      isFalse,
    );
  });

  test(
    'consumes a local request once and only for its original session',
    () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final now = DateTime(2026, 11, 4, 22);
      expect(
        await RecoveryReturn.consumeRequest(prefs, null, now: now),
        isFalse,
      );
      await RecoveryReturn.rememberRequest(prefs, null, now: now);
      expect(
        await RecoveryReturn.consumeRequest(prefs, null, now: now),
        isTrue,
      );
      expect(
        await RecoveryReturn.consumeRequest(prefs, null, now: now),
        isFalse,
      );
      await RecoveryReturn.rememberRequest(prefs, 'alice', now: now);
      expect(
        await RecoveryReturn.consumeRequest(prefs, 'bob', now: now),
        isFalse,
      );
      await RecoveryReturn.rememberRequest(prefs, 'alice', now: now);
      expect(
        await RecoveryReturn.consumeRequest(
          prefs,
          'alice',
          now: now.add(const Duration(hours: 2)),
        ),
        isFalse,
      );
    },
  );

  const key = 'passwordRecoveryReturnRequest';
  test(
    'recovery stores no raw UID and varies the digest per request',
    () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      const uid = 'private-user-id';
      await RecoveryReturn.rememberRequest(prefs, uid);
      await prefs.reload();
      final first = prefs.getStringList(key)!;
      expect(first.join(), isNot(contains(uid)));
      await RecoveryReturn.rememberRequest(prefs, uid);
      await prefs.reload();
      expect(prefs.getStringList(key)![1], isNot(first[1]));
      expect(await RecoveryReturn.consumeRequest(prefs, uid), isTrue);
      expect(await RecoveryReturn.consumeRequest(prefs, uid), isFalse);
    },
  );

  test('rejects and clears legacy plaintext requests', () async {
    SharedPreferences.setMockInitialValues({
      key: ['alice', DateTime.now().millisecondsSinceEpoch.toString()],
    });
    final prefs = await SharedPreferences.getInstance();
    expect(await RecoveryReturn.consumeRequest(prefs, 'alice'), isFalse);
    await prefs.reload();
    expect(prefs.containsKey(key), isFalse);
  });
}
