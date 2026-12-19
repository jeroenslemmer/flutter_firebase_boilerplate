import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const _themeModeKey = 'themeMode';

  final SharedPreferences prefs;

  PreferencesService(this.prefs);

  static const _lastEmailKey = 'lastAuthEmail';

  String get lastEmail => prefs.getString(_lastEmailKey) ?? '';

  Future<void> saveLastEmail(String email) async {
    final value = email.trim();
    if (value == lastEmail) return;
    try {
      if (value.isEmpty) {
        await prefs.remove(_lastEmailKey);
      } else {
        await prefs.setString(_lastEmailKey, value);
      }
    } on Exception {
      // Unavailable local storage must not interrupt authentication.
    }
  }

  String? get paletteName => prefs.getString('colorPalette');
  Future<void> savePalette(String name) async {
    await prefs.setString('colorPalette', name);
  }

  Future<void> saveThemeMode(String value) async {
    await prefs.setString(_themeModeKey, value);
  }

  String? loadThemeMode() {
    return prefs.getString(_themeModeKey);
  }
}
