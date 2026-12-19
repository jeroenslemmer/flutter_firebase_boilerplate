import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../build_info.dart';
import '../test_issues.dart';

class TestButton extends StatelessWidget {
  const TestButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return FilledButton.tonal(
      onPressed: () => showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 16,
          ),
          titlePadding: const EdgeInsets.fromLTRB(20, 8, 8, 0),
          title: const Row(
            children: [
              Expanded(child: Text('Test')),
              CloseButton(),
            ],
          ),
          contentPadding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          content: SizedBox(
            width: 480,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final issue in BuildInfo.issues)
                    IssueInstructions(issue: issue),
                  if (BuildInfo.issues.isNotEmpty) const Divider(),
                  Text(
                    l.versionValue(
                      BuildInfo.versionName.isEmpty
                          ? '—'
                          : BuildInfo.versionName,
                    ),
                  ),
                  Text(l.buildNumberValue(BuildInfo.buildNumber)),
                  Text(
                    l.commitValue(
                      BuildInfo.gitCommit.isEmpty ? '—' : BuildInfo.commitLabel,
                    ),
                  ),
                  Text(l.builtValue(BuildInfo.formattedBuildDate ?? '—')),
                  Text(l.platformValue(BuildInfo.platform)),
                  const BuildDetails(),
                ],
              ),
            ),
          ),
        ),
      ),
      child: const Text('Test'),
    );
  }
}

class IssueInstructions extends StatelessWidget {
  const IssueInstructions({super.key, required this.issue});
  final TestIssue issue;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      childrenPadding: const EdgeInsets.only(bottom: 12),
      expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
      title: Text(issue.title, style: theme.textTheme.titleSmall),
      children: [
        if (issue.setup.isNotEmpty) ...[
          Text(l.testPreparation, style: theme.textTheme.labelLarge),
          const SizedBox(height: 4),
          Text(issue.setup),
          const SizedBox(height: 12),
        ],
        if (issue.steps.isEmpty) Text(l.testStepsMissing),
        for (final step in issue.steps)
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${step.number}. ${step.action}',
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  l.testExpectedResult,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colors.primary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(step.expected, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
      ],
    );
  }
}

class BuildDetails extends StatelessWidget {
  const BuildDetails({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          BuildInfo.kind == 'acceptance'
              ? l.acceptanceBuild
              : l.developmentBuild,
        ),
        if (BuildInfo.gitBranch.isNotEmpty)
          Text(l.branchValue(BuildInfo.gitBranch)),
        if (BuildInfo.local) Text(l.localChanges),
      ],
    );
  }
}
