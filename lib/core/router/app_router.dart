import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

import 'package:go_router/go_router.dart';

import '../../features/auth/login_screen.dart';
import '../../features/auth/register_screen.dart';
import '../../features/auth/welcome_screen.dart';
import '../../features/auth/email_verification_screen.dart';
import '../../features/auth/email_action_screen.dart';
import '../../features/shell/app_shell.dart';

import 'package:firebase_auth/firebase_auth.dart';

import 'auth_refresh_notifier.dart';

final authRefreshNotifier = AuthRefreshNotifier();

String? authRedirect(
  String path, {
  required bool loggedIn,
  required bool requiresVerification,
}) {
  if (path == '/auth/action') return null;
  final public = path == '/' || path == '/login' || path == '/register';
  if (!loggedIn) return public ? null : '/';
  if (requiresVerification) {
    return path == '/verify-email' ? null : '/verify-email';
  }
  return public || path == '/verify-email' ? '/home' : null;
}

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  refreshListenable: authRefreshNotifier,
  redirect: (context, state) {
    final user = FirebaseAuth.instance.currentUser;
    final usesPassword =
        user?.providerData.any(
          (provider) => provider.providerId == 'password',
        ) ??
        false;
    return authRedirect(
      state.matchedLocation,
      loggedIn: user != null,
      requiresVerification: user != null && usesPassword && !user.emailVerified,
    );
  },
  routes: appRoutes,
);

final appRoutes = <RouteBase>[
  GoRoute(
    path: '/',
    builder: (context, state) => const WelcomeScreen(),
    routes: [
      GoRoute(path: 'login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
    ],
  ),
  GoRoute(
    path: '/home',
    builder: (context, state) {
      return const AppShell();
    },
  ),

  GoRoute(
    path: '/auth/action',
    builder: (context, state) {
      final language = state.uri.queryParameters['lang']?.split('-').first;
      final locale = AppLocalizations.supportedLocales
          .where((locale) => locale.languageCode == language)
          .firstOrNull;
      return Localizations.override(
        context: context,
        locale: locale,
        child: EmailActionScreen(
          mode: state.uri.queryParameters['mode'],
          actionCode: state.uri.queryParameters['oobCode'],
          continueUrl: state.uri.queryParameters['continueUrl'],
        ),
      );
    },
  ),

  GoRoute(
    path: '/verify-email',
    builder: (context, state) {
      return const EmailVerificationScreen();
    },
  ),
];
