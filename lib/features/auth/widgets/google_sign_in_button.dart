import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../auth_provider.dart';
import 'package:flutter/foundation.dart';
import 'google_sign_in_web_button_stub.dart'
    if (dart.library.js_interop) 'google_sign_in_web_button.dart'
    as google_web_button;
import '../../../l10n/app_localizations.dart';
import '../auth_error_message.dart';

class GoogleSignInButton extends ConsumerStatefulWidget {
  const GoogleSignInButton({super.key});

  @override
  ConsumerState<GoogleSignInButton> createState() => _GoogleSignInButtonState();
}

class _GoogleSignInButtonState extends ConsumerState<GoogleSignInButton> {
  bool _loading = false;

  Future<void> _loginWithGoogle() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _loading = true);

    try {
      await ref.read(authControllerProvider).signInWithGoogle();
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(authErrorMessage(error, l10n))));
      }
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (kIsWeb) {
      final initialization = ref.watch(googleInitializationProvider);

      return initialization.when(
        loading: () => const SizedBox(
          height: 40,
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (error, stackTrace) => Text(
          l10n.googleSignInUnavailable(error.toString()),
          textAlign: TextAlign.center,
        ),
        data: (_) => google_web_button.buildGoogleSignInWebButton(),
      );
    }

    return _loading
        ? const CircularProgressIndicator()
        : ElevatedButton(
            onPressed: _loginWithGoogle,
            child: Text(l10n.signInWithGoogle),
          );
  }
}
