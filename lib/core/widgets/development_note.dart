import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../test_revision.dart';

class DevelopmentNote extends StatelessWidget {
  const DevelopmentNote({super.key});

  static const enabled = bool.fromEnvironment(
    'SHOW_DEV_WORK',
    defaultValue: kDebugMode,
  );
  static bool get visible =>
      enabled && activeWork.isNotEmpty && !testRevision.endsWith('.000');

  // Reserve space outside the navigator so routes never scroll over the note.
  static Widget wrap(BuildContext context, Widget? child) {
    final content = child ?? const SizedBox.shrink();
    if (!visible) return content;
    return ColoredBox(
      color: Theme.of(context).colorScheme.surface,
      child: SafeArea(
        top: false,
        left: false,
        right: false,
        child: Column(
          children: [
            Expanded(child: content),
            const DevelopmentNote(),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      top: false,
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        child: Text(
          '$testRevision · $activeWork',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall?.copyWith(
            fontSize: 11,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
