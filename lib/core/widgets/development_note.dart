import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../test_revision.dart';
import '../theme/app_spacing.dart';

class DevelopmentNote extends StatelessWidget {
  const DevelopmentNote({super.key});

  static const enabled = bool.fromEnvironment(
    'SHOW_DEV_WORK',
    defaultValue: kDebugMode,
  );

  @override
  Widget build(BuildContext context) {
    if (!enabled || activeWork.isEmpty || testRevision.endsWith('.000')) {
      return const SizedBox.shrink();
    }
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 480),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: colors.secondaryContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(Icons.construction, color: colors.onSecondaryContainer),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                '$testRevision · $activeWork',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSecondaryContainer,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
