import '../../../core/theme/app_theme.dart';

enum AppThemeMode { system, light, dark }

class DeviceSettings {
  final AppPalette palette;
  final AppThemeMode themeMode;

  const DeviceSettings({
    this.palette = AppPalette.classic,
    this.themeMode = AppThemeMode.system,
  });

  DeviceSettings copyWith({AppPalette? palette, AppThemeMode? themeMode}) {
    return DeviceSettings(
      palette: palette ?? this.palette,
      themeMode: themeMode ?? this.themeMode,
    );
  }

  String get themeModeValue {
    return themeMode.name;
  }

  static AppThemeMode themeModeFromString(String? value) {
    return AppThemeMode.values.firstWhere(
      (mode) => mode.name == value,
      orElse: () => AppThemeMode.system,
    );
  }
}
