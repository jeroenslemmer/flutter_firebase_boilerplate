import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../build_info.dart';

class TestButton extends StatelessWidget {
  const TestButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return FilledButton.tonal(
      onPressed: () => showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          scrollable: true,
          title: const Text('Test'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final issue in BuildInfo.issues)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    issue,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
              if (BuildInfo.issues.isNotEmpty) const Divider(),
              Text(
                l.versionValue(
                  BuildInfo.versionName.isEmpty ? '—' : BuildInfo.versionName,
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
          actions: [CloseButton(onPressed: () => Navigator.pop(context))],
        ),
      ),
      child: const Text('Test'),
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
