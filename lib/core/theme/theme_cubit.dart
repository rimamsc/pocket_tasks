import 'package:flutter_bloc/flutter_bloc.dart';

import 'app_theme_config.dart';
import 'theme_state.dart';
import 'theme_storage.dart';

export 'theme_state.dart';

/// Cubit for managing app theme state
class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit(this._themeStorage) : super( ThemeInitial());

  final ThemeStorage _themeStorage;

  /// Initialize theme from storage or use default light theme
  Future<void> initializeTheme() async {
    // Try to load saved preference
    final AppThemeMode? savedMode = _themeStorage.loadThemeMode();

    if (savedMode != null) {
      // Use saved preference
      emit(ThemeLoaded(savedMode));
    } else {
      // First launch - use light theme
      emit(const ThemeLoaded(AppThemeMode.light));
    }
  }

  /// Toggle between light and dark theme
  Future<void> toggleTheme() async {
    final ThemeState currentState = state;
    if (currentState is ThemeLoaded) {
      final AppThemeMode newMode = currentState.mode == AppThemeMode.light
          ? AppThemeMode.dark
          : AppThemeMode.light;

      await _themeStorage.saveThemeMode(newMode);
      emit(ThemeLoaded(newMode));
    }
  }

  /// Set specific theme mode
  Future<void> setThemeMode(AppThemeMode mode) async {
    await _themeStorage.saveThemeMode(mode);
    emit(ThemeLoaded(mode));
  }

  /// Get current theme mode (helper for non-BLoC contexts)
  AppThemeMode get currentMode {
    final ThemeState currentState = state;
    if (currentState is ThemeLoaded) {
      return currentState.mode;
    }
    return AppThemeMode.light; // Default fallback
  }

  /// Check if currently using dark mode
  bool get isDark => currentMode == AppThemeMode.dark;
}
