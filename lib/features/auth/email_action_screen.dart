import '../../core/widgets/watchapp_background.dart';

import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/preferences/preferences_service_provider.dart';
import '../../core/router/open_recovery_link.dart';
import '../../core/router/recovery_return.dart';

import '../../core/theme/app_spacing.dart';
import '../../core/widgets/password_field.dart';
import '../../l10n/app_localizations.dart';
import 'auth_error_message.dart';
import 'auth_provider.dart';

final nativeRecoveryLauncherProvider = Provider<Future<bool> Function(Uri)>(
  (_) => openRecoveryLink,
);

class EmailActionScreen extends ConsumerStatefulWidget {
  const EmailActionScreen({
    required this.mode,
    required this.actionCode,
    this.continueUrl,
    super.key,
  });

  final String? mode;
  final String? actionCode;
  final String? continueUrl;

  @override
  ConsumerState<EmailActionScreen> createState() => _EmailActionScreenState();
}

class _EmailActionScreenState extends ConsumerState<EmailActionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmationController = TextEditingController();

  String? _email;
  Object? _error;
  bool _checking = true;
  bool _saving = false;
  bool _completed = false;
  bool _openingApp = false;

  Widget _appReturnButton(String label, {required bool primary}) {
    Widget button(VoidCallback? onPressed) => primary
        ? FilledButton(onPressed: onPressed, child: Text(label))
        : TextButton(onPressed: onPressed, child: Text(label));

    return button(_openingApp ? null : _openApp);
  }

  Future<void> _openApp() async {
    setState(() => _openingApp = true);
    try {
      // Start directly from the click to preserve the browser's user gesture.
      await ref.read(nativeRecoveryLauncherProvider)(RecoveryReturn.loginUri);
    } catch (_) {
      // Browsers cannot reliably detect installation. Keep fallback visible.
    } finally {
      if (mounted) setState(() => _openingApp = false);
    }
  }

  @override
  void initState() {
    super.initState();
    _verifyCode();
  }

  Future<void> _verifyCode() async {
    final code = widget.actionCode;
    if (!const {
          'resetPassword',
          'verifyEmail',
          'recoverEmail',
          'verifyAndChangeEmail',
        }.contains(widget.mode) ||
        code == null ||
        code.isEmpty) {
      setState(() {
        _checking = false;
        _error = const FormatException('Invalid password reset link');
      });
      return;
    }

    try {
      if (widget.mode != 'resetPassword') {
        await ref
            .read(authControllerProvider)
            .applyEmailAction(code, widget.mode!);
        if (mounted) {
          setState(() {
            _checking = false;
            _completed = true;
          });
        }
        return;
      }
      final email = await ref
          .read(authControllerProvider)
          .verifyPasswordResetCode(code);
      if (mounted) {
        setState(() {
          _email = email;
          _checking = false;
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = error;
          _checking = false;
        });
      }
    }
  }

  Future<void> _openWebLogin() async {
    // The reset link may open on a different origin from the request.
    final email = _email;
    if (_completed && widget.mode == 'resetPassword' && email != null) {
      await ref.read(preferencesServiceProvider).saveLastEmail(email);
    }
    if (mounted) context.go('/login');
  }

  Future<void> _savePassword() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _saving = true);
    try {
      await ref
          .read(authControllerProvider)
          .confirmPasswordReset(widget.actionCode!, _passwordController.text);
      if (mounted) {
        setState(() {
          _saving = false;
          _completed = true;
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = error;
          _saving = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return WatchAppScreen(
      body: Center(
        child: Padding(
          padding: AppSpacing.formPadding,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: _buildContent(l10n),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(AppLocalizations l10n) {
    if (_checking) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_completed) {
      final isPasswordReset = widget.mode == 'resetPassword';
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle_outline, size: 72),
          AppSpacing.gapLg,
          Text(
            widget.mode == 'resetPassword'
                ? l10n.passwordChanged
                : widget.mode == 'recoverEmail'
                ? l10n.emailAddressRestored
                : l10n.emailAddressConfirmed,
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          AppSpacing.gapLg,
          if (isPasswordReset &&
              RecoveryReturn.targetFromContinueUrl(widget.continueUrl) !=
                  null) ...[
            _appReturnButton(l10n.openNativeApp, primary: true),
            AppSpacing.gapMd,
            Text(l10n.nativeAppReturnHint, textAlign: TextAlign.center),
            TextButton(
              onPressed: _openWebLogin,
              child: Text(l10n.loginInBrowser),
            ),
          ] else ...[
            FilledButton(
              onPressed: _openWebLogin,
              child: Text(
                isPasswordReset ? l10n.loginInBrowser : l10n.backToLogin,
              ),
            ),
            if (isPasswordReset)
              _appReturnButton(l10n.openNativeApp, primary: false),
          ],
        ],
      );
    }

    if (_error != null) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.link_off_outlined, size: 72),
          AppSpacing.gapLg,
          Text(
            _error is FormatException ||
                    (_error is FirebaseAuthException &&
                        const {
                          'invalid-action-code',
                          'expired-action-code',
                        }.contains((_error as FirebaseAuthException).code))
                ? l10n.invalidEmailActionLink
                : authErrorMessage(_error!, l10n),
            textAlign: TextAlign.center,
          ),
          AppSpacing.gapLg,
          FilledButton(
            onPressed: () => context.go('/login'),
            child: Text(l10n.backToLogin),
          ),
        ],
      );
    }

    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.chooseNewPassword,
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          AppSpacing.gapSm,
          Text(_email ?? '', textAlign: TextAlign.center),
          AppSpacing.gapLg,
          PasswordField(
            labelText: l10n.newPassword,
            controller: _passwordController,
            autofocus: true,
            autofillHints: const [AutofillHints.newPassword],
            validator: (value) => value == null || value.length < 6
                ? l10n.passwordMinimumLength
                : null,
          ),
          AppSpacing.gapMd,
          PasswordField(
            labelText: l10n.confirmNewPassword,
            controller: _confirmationController,
            autofillHints: const [AutofillHints.newPassword],
            validator: (value) => value != _passwordController.text
                ? l10n.passwordsDoNotMatch
                : null,
          ),
          AppSpacing.gapLg,
          FilledButton(
            onPressed: _saving ? null : _savePassword,
            child: _saving
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l10n.savePassword),
          ),
        ],
      ),
    );
  }
}
