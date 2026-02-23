import 'package:flutter/material.dart';

/// Enum representing the available theme modes for the app
enum AppThemeMode {
  /// Light theme mode
  light,

  /// Dark theme mode
  dark,
}

/// Configuration class for app theme
class AppThemeConfig {
  AppThemeConfig._();

  /// Get the current theme data dynamically
  static AppThemeData themeOf(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;
    return isDark ? AppThemeData.dark() : AppThemeData.light();
  }

  /// Check if currently in dark mode
  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }
}

/// Theme data for the app
class AppThemeData {
  const AppThemeData({
    required this.scaffoldBackgroundColor,
    required this.primaryColor,
    required this.accentColor,
    required this.bodyTextColor,
    required this.titleColor,
    required this.subtitleColor,
    required this.captionColor,
    required this.inputBackgroundColor,
    required this.inputBorderColor,
    required this.dialogBackgroundColor,
    required this.shimmerBaseColor,
    required this.shimmerHighlightColor,
  });

  factory AppThemeData.light() {
    return const AppThemeData(
      scaffoldBackgroundColor: Color(0xFFFFFFFF),
      primaryColor: Color(0xFF007AFF),
      accentColor: Color(0xFF007AFF),
      bodyTextColor: Color(0xFF333333),
      titleColor: Color(0xFF000000),
      subtitleColor: Color(0xFF666666),
      captionColor: Color(0xFF999999),
      inputBackgroundColor: Color(0xFFF5F5F5),
      inputBorderColor: Color(0xFFE0E0E0),
      dialogBackgroundColor: Color(0xFFFFFFFF),
      shimmerBaseColor: Color(0xFFE0E0E0),
      shimmerHighlightColor: Color(0xFFF5F5F5),
    );
  }

  factory AppThemeData.dark() {
    return const AppThemeData(
      scaffoldBackgroundColor: Color(0xFF121212),
      primaryColor: Color(0xFF64B5F6),
      accentColor: Color(0xFF64B5F6),
      bodyTextColor: Color(0xFFE0E0E0),
      titleColor: Color(0xFFFFFFFF),
      subtitleColor: Color(0xFFB0B0B0),
      captionColor: Color(0xFF888888),
      inputBackgroundColor: Color(0xFF2A2A2A),
      inputBorderColor: Color(0xFF404040),
      dialogBackgroundColor: Color(0xFF1E1E1E),
      shimmerBaseColor: Color(0xFF404040),
      shimmerHighlightColor: Color(0xFF555555),
    );
  }

  final Color scaffoldBackgroundColor;
  final Color primaryColor;
  final Color accentColor;
  final Color bodyTextColor;
  final Color titleColor;
  final Color subtitleColor;
  final Color captionColor;
  final Color inputBackgroundColor;
  final Color inputBorderColor;
  final Color dialogBackgroundColor;
  final Color shimmerBaseColor;
  final Color shimmerHighlightColor;
}
