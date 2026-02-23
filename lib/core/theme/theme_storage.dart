import 'package:shared_preferences/shared_preferences.dart';

import 'app_theme_config.dart';

/// Service for persisting theme preferences
class ThemeStorage {
  ThemeStorage(this._prefs);

  final SharedPreferences _prefs;
  static const String _themeKey = 'app_theme_mode';

  /// Save the theme mode to local storage
  Future<void> saveThemeMode(AppThemeMode mode) async {
    await _prefs.setString(_themeKey, mode.name);
  }

  /// Load the theme mode from local storage
  /// Returns null if no preference is saved (first launch)
  AppThemeMode? loadThemeMode() {
    final String? themeName = _prefs.getString(_themeKey);
    if (themeName == null) {
      return null;
    }

    return AppThemeMode.values.firstWhere(
      (AppThemeMode mode) => mode.name == themeName,
      orElse: () => AppThemeMode.light,
    );
  }

  /// Clear saved theme preference
  Future<void> clearThemeMode() async {
    await _prefs.remove(_themeKey);
  }
}
