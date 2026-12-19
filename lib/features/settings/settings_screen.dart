import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/auth_provider.dart';
import '../auth/user_profile_provider.dart';
import 'device/device_settings.dart';
import 'device/device_settings_controller_provider.dart';
import 'device/device_settings_provider.dart';

import '../../core/theme/app_theme.dart';
import '../../l10n/app_localizations.dart';

class SettingsMenu extends ConsumerWidget {
  const SettingsMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final settings = ref.watch(deviceSettingsProvider);
    final controller = ref.read(deviceSettingsControllerProvider);

    return ExpansionTile(
      leading: const Icon(Icons.settings_outlined),
      title: Text(l10n.settings),
      shape: const Border(),
      children: [
        ExpansionTile(
          tilePadding: const EdgeInsetsDirectional.only(start: 40, end: 16),
          leading: const Icon(Icons.brightness_6_outlined),
          title: Text(l10n.theme),
          shape: const Border(),
          children: [
            RadioGroup<AppThemeMode>(
              groupValue: settings.themeMode,
              onChanged: (value) {
                if (value != null) {
                  controller.setThemeMode(value);
                }
              },
              child: Column(
                children: [
                  RadioListTile<AppThemeMode>(
                    contentPadding: const EdgeInsetsDirectional.only(
                      start: 64,
                      end: 12,
                    ),
                    title: Text(l10n.systemTheme),
                    value: AppThemeMode.system,
                  ),

                  RadioListTile<AppThemeMode>(
                    contentPadding: const EdgeInsetsDirectional.only(
                      start: 64,
                      end: 12,
                    ),
                    title: Text(l10n.lightTheme),
                    value: AppThemeMode.light,
                  ),

                  RadioListTile<AppThemeMode>(
                    contentPadding: const EdgeInsetsDirectional.only(
                      start: 64,
                      end: 12,
                    ),
                    title: Text(l10n.darkTheme),
                    value: AppThemeMode.dark,
                  ),
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          tilePadding: const EdgeInsetsDirectional.only(start: 40, end: 16),
          leading: const Icon(Icons.palette_outlined),
          title: Text(l10n.colorPalette),
          shape: const Border(),
          children: [
            RadioGroup<AppPalette>(
              groupValue: settings.palette,
              onChanged: (value) {
                if (value != null) controller.setPalette(value);
              },
              child: Column(
                children: [
                  for (final palette in AppPalette.values) _PaletteRow(palette),
                ],
              ),
            ),
          ],
        ),
        const _LanguageMenu(),
      ],
    );
  }
}

class _PaletteRow extends StatelessWidget {
  const _PaletteRow(this.palette);
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = palette.scheme(Theme.of(context).brightness);
    return RadioListTile<AppPalette>(
      dense: true,
      contentPadding: const EdgeInsetsDirectional.only(start: 40, end: 16),
      value: palette,
      title: Text(switch (palette) {
        AppPalette.classic => l10n.paletteClassic,
        AppPalette.ocean => l10n.paletteOcean,
        AppPalette.forest => l10n.paletteForest,
        AppPalette.lavender => l10n.paletteLavender,
        AppPalette.coral => l10n.paletteCoral,
      }),
      secondary: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final color in [palette.header, scheme.primary, scheme.surface])
            Container(
              width: 18,
              height: 18,
              margin: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: scheme.outlineVariant),
              ),
            ),
        ],
      ),
    );
  }
}

class _LanguageMenu extends ConsumerStatefulWidget {
  const _LanguageMenu();

  @override
  ConsumerState<_LanguageMenu> createState() => _LanguageMenuState();
}

class _LanguageMenuState extends ConsumerState<_LanguageMenu> {
  bool _isSavingLanguage = false;

  Future<void> _setLanguage(String uid, String language) async {
    setState(() => _isSavingLanguage = true);

    try {
      await ref
          .read(firestoreServiceProvider)
          .updateUserLanguage(uid, language);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.languageSaveFailed),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSavingLanguage = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(userProfileProvider);
    final profile = state.value;
    final languages = {
      'nl': l10n.dutch,
      'en': l10n.english,
      'fr': l10n.french,
      'de': l10n.german,
      'es': l10n.spanish,
      'pt': l10n.portuguese,
      'it': l10n.italian,
      'pl': l10n.polish,
      'sv': l10n.swedish,
      'da': l10n.danish,
      'nb': l10n.norwegian,
    };
    // German Dänisch and French Néerlandais sort by their base vowels.
    String sortKey(String name) =>
        name.toLowerCase().replaceAll('é', 'e').replaceAll('ä', 'a');
    final sortedLanguages = languages.entries.toList()
      ..sort((a, b) => sortKey(a.value).compareTo(sortKey(b.value)));
    return ExpansionTile(
      tilePadding: const EdgeInsetsDirectional.only(start: 40, end: 16),
      leading: const Icon(Icons.language),
      title: Text(l10n.appLanguage),
      shape: const Border(),
      children: [
        if (state.isLoading || _isSavingLanguage)
          const LinearProgressIndicator(),
        if (profile == null && !state.isLoading)
          ListTile(title: Text(l10n.noProfileFound)),
        if (profile != null)
          RadioGroup<String>(
            groupValue: languages.containsKey(profile.language)
                ? profile.language
                : 'nl',
            onChanged: (value) {
              if (!_isSavingLanguage &&
                  value != null &&
                  value != profile.language) {
                _setLanguage(profile.uid, value);
              }
            },
            child: Column(
              children: [
                for (final language in sortedLanguages)
                  RadioListTile<String>(
                    dense: true,
                    visualDensity: const VisualDensity(vertical: -2),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    selected: language.key == profile.language,
                    contentPadding: const EdgeInsetsDirectional.only(
                      start: 64,
                      end: 12,
                    ),
                    enabled: !_isSavingLanguage,
                    title: Text(
                      language.value,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: language.key == profile.language
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                    value: language.key,
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
