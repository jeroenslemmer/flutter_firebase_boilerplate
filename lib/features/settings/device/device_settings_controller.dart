import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_theme.dart';
import 'device_settings.dart';
import 'device_settings_provider.dart';
import '../../../core/preferences/preferences_service.dart';

class DeviceSettingsController {
  final Ref ref;
  final PreferencesService _preferences;

  DeviceSettingsController(this.ref, this._preferences);

  DeviceSettings get settings => ref.read(deviceSettingsProvider);

  Future<void> setThemeMode(AppThemeMode mode) async {
    ref.read(deviceSettingsProvider.notifier).state = settings.copyWith(
      themeMode: mode,
    );
    await _preferences.saveThemeMode(mode.name);
  }

  Future<void> setPalette(AppPalette palette) async {
    ref.read(deviceSettingsProvider.notifier).state = settings.copyWith(
      palette: palette,
    );
    await _preferences.savePalette(palette.name);
  }

  Future<void> loadSettings() async {
    final palette = AppPalette.values.firstWhere(
      (p) => p.name == _preferences.paletteName,
      orElse: () => AppPalette.classic,
    );
    final saved = _preferences.loadThemeMode();

    final mode = DeviceSettings.themeModeFromString(saved);

    ref.read(deviceSettingsProvider.notifier).state = settings.copyWith(
      themeMode: mode,
      palette: palette,
    );
  }
}
