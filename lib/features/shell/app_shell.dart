import 'package:material_ui/material_ui.dart';

import '../home/home_screen.dart';
import '../profile/profile_screen.dart';
import '../settings/settings_screen.dart';
import '../../l10n/app_localizations.dart';
import '../../core/build_info.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  final List<Widget> _pages = [
    HomeScreen(),
    const ProfileScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          children: [
            IconButton(
              tooltip: l10n.home,
              icon: Icon(
                Icons.home,
                color: _index == 0
                    ? Theme.of(context).colorScheme.primary
                    : null,
              ),
              onPressed: () => setState(() => _index = 0),
            ),
            const Spacer(),
            PopupMenuButton<_MenuDestination>(
              tooltip: l10n.menu,
              icon: const Icon(Icons.menu),
              onSelected: (destination) {
                switch (destination) {
                  case _MenuDestination.profile:
                    setState(() => _index = 1);
                  case _MenuDestination.settings:
                    setState(() => _index = 2);
                  case _MenuDestination.info:
                    showAboutDialog(
                      context: context,
                      applicationName: 'Base App',
                      applicationVersion: BuildInfo.version.isEmpty
                          ? null
                          : l10n.versionValue(BuildInfo.versionName),
                      children: [
                        const SizedBox(height: 8),
                        if (BuildInfo.buildNumber case final number?)
                          Text(l10n.buildNumberValue(number)),
                        if (BuildInfo.gitBranch.isNotEmpty)
                          Text(l10n.branchValue(BuildInfo.gitBranch)),
                        if (BuildInfo.gitCommit.isNotEmpty)
                          Text(l10n.commitValue(BuildInfo.gitCommit)),
                        if (BuildInfo.formattedBuildDate case final date?)
                          Text(l10n.builtValue(date)),
                        Text(l10n.platformValue(BuildInfo.platform)),
                      ],
                    );
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: _MenuDestination.profile,
                  child: ListTile(
                    leading: const Icon(Icons.person),
                    title: Text(l10n.profile),
                  ),
                ),
                PopupMenuItem(
                  value: _MenuDestination.settings,
                  child: ListTile(
                    leading: const Icon(Icons.settings),
                    title: Text(l10n.settings),
                  ),
                ),
                PopupMenuItem(
                  value: _MenuDestination.info,
                  child: ListTile(
                    leading: const Icon(Icons.info_outline),
                    title: Text(l10n.info),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

enum _MenuDestination { profile, settings, info }
