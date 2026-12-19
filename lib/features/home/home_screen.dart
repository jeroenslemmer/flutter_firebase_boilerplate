import '../../core/build_info.dart';
import '../../core/widgets/test_button.dart';
import '../../core/widgets/watchapp_background.dart';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/auth_provider.dart';
import '../../core/theme/app_spacing.dart';
import '../../l10n/app_localizations.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final user = ref.watch(authStateProvider);
    final theme = Theme.of(context);
    return user.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),

      error: (error, stack) => Scaffold(
        body: Center(child: Text(l10n.errorWithDetails(error.toString()))),
      ),

      data: (appUser) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: watchAppHeader(context),
            foregroundColor: Colors.black,
            surfaceTintColor: Colors.transparent,
            title: Text(l10n.home),
            actions: [
              IconButton(
                tooltip: l10n.signOut,
                icon: const Icon(Icons.logout),
                onPressed: () {
                  ref.read(authControllerProvider).signOut();
                },
              ),
              if (BuildInfo.testing)
                const Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: TestButton(),
                ),
            ],
          ),

          body: LayoutBuilder(
            builder: (context, bounds) {
              final logoSpace = (bounds.maxHeight * 0.53).clamp(150.0, 480.0);
              return SingleChildScrollView(
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: WatchAppBackground(logoSpace: logoSpace),
                    ),
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        minWidth: bounds.maxWidth,
                        minHeight: bounds.maxHeight,
                      ),
                      child: Padding(
                        padding: AppSpacing.screenPadding,
                        child: Column(
                          children: [
                            SizedBox(height: logoSpace - AppSpacing.md),
                            Text(
                              l10n.welcome,
                              style: theme.textTheme.headlineMedium,
                            ),
                            AppSpacing.gapMd,
                            Text(
                              appUser?.displayName ?? l10n.noName,
                              style: theme.textTheme.titleMedium,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
