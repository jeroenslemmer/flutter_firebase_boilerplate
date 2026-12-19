import '../../core/build_info.dart';
import '../../core/widgets/test_button.dart';
import '../../core/widgets/watchapp_background.dart';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'auth_controller.dart';
import 'auth_error_message.dart';
import 'auth_provider.dart';
import 'forgot_password_screen.dart';
import 'register_screen.dart';
import '../../core/preferences/preferences_service_provider.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/password_field.dart';
import '../../l10n/app_localizations.dart';

// Match the recovery form for a remembered web address. Keep username
// suggestions for first-time sign-in and native password managers.
List<String> loginEmailHints({required bool web, required bool remembered}) =>
    web && remembered
    ? const [AutofillHints.email]
    : const [AutofillHints.username, AutofillHints.email];

enum LoginMethod { email, google, apple }

const configuredLoginMethods = <LoginMethod>{
  if (bool.fromEnvironment('LOGIN_EMAIL', defaultValue: true))
    LoginMethod.email,
  if (bool.fromEnvironment('LOGIN_GOOGLE', defaultValue: true))
    LoginMethod.google,
  if (bool.fromEnvironment('LOGIN_APPLE')) LoginMethod.apple,
};

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key, this.methods = configuredLoginMethods});

  final Set<LoginMethod> methods;

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  late final TextEditingController _emailController;

  late final List<String> _emailHints;
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  AuthController get _authController => ref.read(authControllerProvider);

  LoginMethod? _pending;
  bool get _loading => _pending != null;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(
      text: widget.methods.contains(LoginMethod.email)
          ? ref.read(preferencesServiceProvider).lastEmail
          : '',
    );
    _emailHints = loginEmailHints(
      web: kIsWeb,
      remembered: _emailController.text.isNotEmpty,
    );
  }

  Future<void> _openForgotPassword() async {
    final resetEmail = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            ForgotPasswordScreen(initialEmail: _emailController.text.trim()),
      ),
    );

    if (resetEmail != null && mounted) {
      _emailController.text = resetEmail;
      _passwordController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.passwordResetEmailSent),
        ),
      );
    }
  }

  Future<void> _login(LoginMethod method) async {
    final l10n = AppLocalizations.of(context)!;
    if (_loading ||
        (method == LoginMethod.email && !_formKey.currentState!.validate())) {
      return;
    }
    setState(() => _pending = method);
    try {
      switch (method) {
        case LoginMethod.email:
          await _authController.signIn(
            _emailController.text.trim(),
            _passwordController.text,
          );
        case LoginMethod.google:
          await _authController.signInWithGoogle();
        case LoginMethod.apple:
          await _authController.signInWithApple();
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(authErrorMessage(error, l10n))));
      }
    } finally {
      if (mounted) {
        setState(() => _pending = null);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final theme = Theme.of(context);
    final linkStyle = TextButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      textStyle: theme.textTheme.labelMedium?.copyWith(fontSize: 12),
    );
    return Scaffold(
      appBar: BuildInfo.testing || Navigator.of(context).canPop()
          ? AppBar(
              backgroundColor: watchAppHeader(context),
              foregroundColor: Colors.black,
              leading: Navigator.of(context).canPop()
                  ? const BackButton()
                  : null,
              actions: const [
                if (BuildInfo.testing)
                  Padding(
                    padding: EdgeInsets.only(right: 8),
                    child: TestButton(),
                  ),
              ],
            )
          : null,
      body: LayoutBuilder(
        builder: (context, bounds) {
          final inset = MediaQuery.paddingOf(context);
          final available = bounds.maxHeight - inset.vertical;
          final logoHeight = (available - 425).clamp(90.0, 360.0);
          return SingleChildScrollView(
            child: Stack(
              children: [
                Positioned.fill(
                  child: WatchAppBackground(
                    logoSpace: logoHeight,
                    topInset: inset.top,
                  ),
                ),
                SafeArea(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: 528,
                        minHeight: available.clamp(0.0, double.infinity),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              SizedBox(height: logoHeight),
                              Text(
                                l10n.login,
                                style: theme.textTheme.headlineMedium,
                              ),
                              AppSpacing.gapMd,
                              if (widget.methods.contains(
                                LoginMethod.email,
                              )) ...[
                                TextFormField(
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  autofillHints: _emailHints,
                                  textInputAction: TextInputAction.next,
                                  decoration: InputDecoration(
                                    labelText: l10n.email,
                                  ),
                                  validator: (value) =>
                                      value == null ||
                                          value.trim().isEmpty ||
                                          !value.contains('@')
                                      ? l10n.enterValidEmail
                                      : null,
                                ),

                                AppSpacing.gapMd,

                                PasswordField(
                                  labelText: l10n.password,
                                  controller: _passwordController,
                                  autofillHints: const [AutofillHints.password],
                                  textInputAction: TextInputAction.done,
                                  validator: (value) =>
                                      value == null || value.isEmpty
                                      ? l10n.enterPassword
                                      : null,
                                  onFieldSubmitted: (_) =>
                                      _login(LoginMethod.email),
                                ),

                                AppSpacing.gapLg,
                              ],
                              if (widget.methods.isEmpty)
                                Text(l10n.authErrorOperationNotAllowed),
                              for (final method in LoginMethod.values)
                                if (widget.methods.contains(method)) ...[
                                  ElevatedButton(
                                    onPressed: _loading
                                        ? null
                                        : () => _login(method),
                                    child: _pending == method
                                        ? const SizedBox.square(
                                            dimension: 18,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                            ),
                                          )
                                        : Text(switch (method) {
                                            LoginMethod.email => l10n.login,
                                            LoginMethod.google =>
                                              l10n.signInWithGoogle,
                                            LoginMethod.apple =>
                                              l10n.signInWithApple,
                                          }),
                                  ),
                                  AppSpacing.gapSm,
                                ],
                              if (widget.methods.contains(
                                LoginMethod.email,
                              )) ...[
                                Row(
                                  children: [
                                    Expanded(
                                      child: TextButton(
                                        style: linkStyle,
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) =>
                                                  const RegisterScreen(),
                                            ),
                                          );
                                        },
                                        child: Text(
                                          l10n.createNewAccount,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: TextButton(
                                        style: linkStyle,
                                        onPressed: _loading
                                            ? null
                                            : _openForgotPassword,
                                        child: Text(
                                          l10n.forgotPassword,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
