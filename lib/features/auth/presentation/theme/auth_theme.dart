import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme_config.dart';
import '../../../../core/theme/theme_cubit.dart';

/// Auth screen theme mode
enum AuthThemeMode { dark, light }

/// Global configuration for auth screens theme
class AuthThemeConfig {
  AuthThemeConfig._();

  /// Get the current theme data dynamically from ThemeCubit
  /// This method should be used instead of the static `theme` getter for dynamic theme support
  static AuthThemeData themeOf(BuildContext context) {
    final ThemeState themeState = context.watch<ThemeCubit>().state;

    if (themeState is ThemeLoaded) {
      return themeState.mode == AppThemeMode.dark
          ? AuthThemeData.dark()
          : AuthThemeData.light();
    }

    // Default to light theme if state is not loaded yet
    return AuthThemeData.light();
  }

  /// Get the current theme mode from context
  static AuthThemeMode modeOf(BuildContext context) {
    final ThemeState themeState = context.watch<ThemeCubit>().state;

    if (themeState is ThemeLoaded) {
      return themeState.mode == AppThemeMode.dark
          ? AuthThemeMode.dark
          : AuthThemeMode.light;
    }

    return AuthThemeMode.light;
  }

  /// DEPRECATED: Use `themeOf(context)` instead for dynamic theme support
  static AuthThemeData get theme => AuthThemeData.light();
}

/// Theme data for auth screens
class AuthThemeData {
  const AuthThemeData({
    required this.scaffoldBackgroundColor,
    required this.gradientColors,
    required this.gradientStops,
    required this.titleColor,
    required this.subtitleColor,
    required this.inputBackgroundColor,
    required this.inputLabelColor,
    required this.inputTextColor,
    required this.inputHintColor,
    required this.inputBorderColor,
    required this.inputFocusedBorderColor,
    required this.inputCursorColor,
    required this.backButtonBackgroundColor,
    required this.backButtonBorderColor,
    required this.backButtonIconColor,
    required this.primaryButtonBackgroundColor,
    required this.primaryButtonForegroundColor,
    required this.secondaryButtonBackgroundColor,
    required this.secondaryButtonForegroundColor,
    required this.secondaryButtonBorderColor,
    required this.accentColor,
    required this.logoAsset,
    required this.useGradientBackground,
  });

  /// Dark theme for auth screens
  factory AuthThemeData.dark() {
    return AuthThemeData(
      scaffoldBackgroundColor: AppColors.primaryDark,
      gradientColors: const <Color>[Color(0xFF1A3A5C), AppColors.primaryDark, Color(0xFF0D1B2A)],
      gradientStops: const <double>[0.0, 0.5, 1.0],
      titleColor: AppColors.white,
      subtitleColor: AppColors.white.withValues(alpha: 0.7),
      inputBackgroundColor: AppColors.white.withValues(alpha: 0.08),
      inputLabelColor: AppColors.white.withValues(alpha: 0.9),
      inputTextColor: AppColors.white,
      inputHintColor: AppColors.white.withValues(alpha: 0.4),
      inputBorderColor: AppColors.white.withValues(alpha: 0.2),
      inputFocusedBorderColor: AppColors.secondary,
      inputCursorColor: AppColors.secondary,
      backButtonBackgroundColor: AppColors.white.withValues(alpha: 0.1),
      backButtonBorderColor: AppColors.white.withValues(alpha: 0.2),
      backButtonIconColor: AppColors.white,
      primaryButtonBackgroundColor: AppColors.secondary,
      primaryButtonForegroundColor: AppColors.primaryDark,
      secondaryButtonBackgroundColor: Colors.transparent,
      secondaryButtonForegroundColor: AppColors.white,
      secondaryButtonBorderColor: AppColors.white.withValues(alpha: 0.3),
      accentColor: AppColors.secondary,
      logoAsset: 'assets/images/app_logo_white.png',
      useGradientBackground: true,
    );
  }

  /// Light theme for auth screens
  factory AuthThemeData.light() {
    return AuthThemeData(
      scaffoldBackgroundColor: AppColors.white, // AppColors.background
      gradientColors: const <Color>[AppColors.background, AppColors.background],
      gradientStops: const <double>[0.0, 1.0],
      titleColor: AppColors.primary,
      subtitleColor: AppColors.textSecondary,
      inputBackgroundColor: AppColors.inputBackground,
      inputLabelColor: AppColors.textPrimary,
      inputTextColor: AppColors.textPrimary,
      inputHintColor: AppColors.textHint,
      inputBorderColor: AppColors.inputBorder,
      inputFocusedBorderColor: AppColors.primary,
      inputCursorColor: AppColors.primary,
      backButtonBackgroundColor: AppColors.white,
      backButtonBorderColor: AppColors.inputBorder,
      backButtonIconColor: AppColors.textPrimary,
      primaryButtonBackgroundColor: AppColors.primary,
      primaryButtonForegroundColor: AppColors.white,
      secondaryButtonBackgroundColor: Colors.transparent,
      secondaryButtonForegroundColor: AppColors.primary,
      secondaryButtonBorderColor: AppColors.primary,
      accentColor: AppColors.primary,
      logoAsset: 'assets/images/app_logo_dark.png',
      useGradientBackground: false,
    );
  }

  // Background
  final Color scaffoldBackgroundColor;
  final List<Color> gradientColors;
  final List<double> gradientStops;
  final bool useGradientBackground;

  // Typography
  final Color titleColor;
  final Color subtitleColor;

  // Input fields
  final Color inputBackgroundColor;
  final Color inputLabelColor;
  final Color inputTextColor;
  final Color inputHintColor;
  final Color inputBorderColor;
  final Color inputFocusedBorderColor;
  final Color inputCursorColor;

  // Back button
  final Color backButtonBackgroundColor;
  final Color backButtonBorderColor;
  final Color backButtonIconColor;

  // Primary button
  final Color primaryButtonBackgroundColor;
  final Color primaryButtonForegroundColor;

  // Secondary button
  final Color secondaryButtonBackgroundColor;
  final Color secondaryButtonForegroundColor;
  final Color secondaryButtonBorderColor;

  // Accent
  final Color accentColor;

  // Assets
  final String logoAsset;
}
