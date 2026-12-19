import '../../core/build_info.dart';
import '../../core/widgets/test_button.dart';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_spacing.dart';
import '../../core/widgets/watchapp_background.dart';
import '../../l10n/app_localizations.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final buttonStyle = ElevatedButton.styleFrom(
      minimumSize: const Size.fromHeight(42),
      tapTargetSize: MaterialTapTargetSize.padded,
    );
    final page = WatchAppScreen(
      logoFraction: .48,
      aboveLogo: Text(
        'WatchApp',
        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
          color: const Color(0xFF271B12),
          fontSize: 40,
          fontWeight: FontWeight.w700,
          letterSpacing: -.8,
        ),
      ),
      body: Padding(
        padding: AppSpacing.formPadding,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 260),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.welcome,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Column(
                  children: [
                    ElevatedButton(
                      style: buttonStyle,
                      onPressed: () => context.go('/login'),
                      child: Text(l10n.login),
                    ),
                    AppSpacing.gapSm,
                    ElevatedButton(
                      style: buttonStyle,
                      onPressed: () => context.go('/register'),
                      child: Text(l10n.newAccount),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (!BuildInfo.testing) return page;
    return Stack(
      children: [
        page,
        const Positioned(
          top: 4,
          right: 8,
          child: SafeArea(child: TestButton()),
        ),
      ],
    );
  }
}
