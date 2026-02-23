import 'package:equatable/equatable.dart';

import 'app_theme_config.dart';

/// Base class for theme states
abstract class ThemeState extends Equatable {
  const ThemeState();

  @override
  List<Object?> get props => <Object?>[];
}

/// Initial state when theme is not loaded
class ThemeInitial extends ThemeState {}

/// State when theme is loaded with a mode
class ThemeLoaded extends ThemeState {
  const ThemeLoaded(this.mode);

  final AppThemeMode mode;

  @override
  List<Object?> get props => <Object?>[mode];
}
