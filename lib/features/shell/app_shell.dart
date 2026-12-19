import '../../core/widgets/test_button.dart';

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

  final List<Widget> _pages = [HomeScreen(), const ProfileScreen()];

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
            Builder(
              builder: (context) => IconButton(
                tooltip: l10n.menu,
                icon: const Icon(Icons.menu),
                onPressed: Scaffold.of(context).openEndDrawer,
              ),
            ),
          ],
        ),
      ),
      endDrawer: Drawer(
        width: 312,
        backgroundColor: Theme.of(context).colorScheme.surface,
        child: SafeArea(
          child: Column(
            children: [
              ListTile(
                title: Text(
                  l10n.menu,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                trailing: const CloseButton(),
              ),
              const Divider(height: 1),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.person_outline),
                        title: Text(l10n.profile),
                        onTap: () {
                          Navigator.of(context).pop();
                          setState(() => _index = 1);
                        },
                      ),
                      const SettingsMenu(),
                      ListTile(
                        leading: const Icon(Icons.info_outline),
                        title: Text(l10n.info),
                        onTap: () {
                          Navigator.of(context).pop();
                          showAboutDialog(
                            context: context,
                            applicationName: 'WatchApp',
                            applicationVersion: BuildInfo.version.isEmpty
                                ? null
                                : l10n.versionValue(BuildInfo.versionName),
                            children: [
                              const SizedBox(height: 8),
                              Text(
                                l10n.buildNumberValue(BuildInfo.buildNumber),
                              ),
                              if (BuildInfo.testing) const BuildDetails(),
                              if (BuildInfo.testing &&
                                  BuildInfo.gitCommit.isNotEmpty)
                                Text(l10n.commitValue(BuildInfo.commitLabel)),
                              if (BuildInfo.formattedBuildDate case final date?)
                                Text(l10n.builtValue(date)),
                              Text(l10n.platformValue(BuildInfo.platform)),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
