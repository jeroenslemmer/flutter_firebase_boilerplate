import '../../core/widgets/watchapp_background.dart';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/preferences/preferences_service_provider.dart';
import '../../core/theme/app_spacing.dart';
import '../../l10n/app_localizations.dart';
import 'auth_error_message.dart';
import 'auth_provider.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key, this.initialEmail = ''});

  final String initialEmail;

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    final email = widget.initialEmail.trim();
    _emailController = TextEditingController(
      text: email.isEmpty
          ? ref.read(preferencesServiceProvider).lastEmail
          : email,
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _sendResetEmail() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _loading = true);
    final l10n = AppLocalizations.of(context)!;
    final email = _emailController.text.trim();
    try {
      await ref
          .read(authControllerProvider)
          .sendPasswordResetEmail(
            email,
            languageCode: Localizations.localeOf(context).languageCode,
          );
      if (mounted) {
        Navigator.pop(context, email);
      }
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

    return WatchAppScreen(
      title: Text(l10n.resetPassword),
      body: Center(
        child: Padding(
          padding: AppSpacing.formPadding,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.passwordResetInstructions,
                    textAlign: TextAlign.center,
                  ),
                  AppSpacing.gapLg,
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(labelText: l10n.email),
                    validator: (value) =>
                        value == null ||
                            value.trim().isEmpty ||
                            !value.contains('@')
                        ? l10n.enterValidEmail
                        : null,
                    onFieldSubmitted: (_) =>
                        _loading ? null : _sendResetEmail(),
                  ),
                  AppSpacing.gapLg,
                  FilledButton(
                    onPressed: _loading ? null : _sendResetEmail,
                    child: _loading
                        ? const SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(l10n.sendResetEmail),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
