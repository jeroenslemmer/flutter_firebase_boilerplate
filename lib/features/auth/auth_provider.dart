import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/firebase/auth_service.dart';
import '../../core/firebase/firestore_service.dart';
import '../../core/models/app_user.dart';
import '../../core/preferences/preferences_service_provider.dart';
import '../../core/router/router_refresh_notifier.dart';
import 'auth_controller.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(
    onSignedIn: (uid) =>
        ref.read(firestoreServiceProvider).createUserIfNeeded(uid),
  );
});

final googleInitializationProvider = FutureProvider<void>((ref) {
  return ref.watch(authServiceProvider).googleInitialization;
});

final authControllerProvider = Provider<AuthController>((ref) {
  return AuthController(
    ref.read(authServiceProvider),
    ref.read(firestoreServiceProvider),
    ref.read(preferencesServiceProvider),
  );
});

final authStateProvider = StreamProvider<AppUser?>((ref) {
  final preferences = ref.read(preferencesServiceProvider);
  return ref.read(authServiceProvider).appUserChanges.map((user) {
    final email = user?.email;
    if (email != null && email.isNotEmpty) {
      unawaited(preferences.saveLastEmail(email));
    }
    return user;
  });
});

final routerRefreshProvider = Provider<RouterRefreshNotifier>((ref) {
  return RouterRefreshNotifier(ref);
});

final firestoreServiceProvider = Provider<FirestoreService>((ref) {
  return FirestoreService();
});
