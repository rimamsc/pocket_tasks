import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Font size definitions
class AppFontSizes {
  AppFontSizes._();

  static const double h1 = 48.0;
  static const double h2 = 40.0;
  static const double h3 = 32.0;
  static const double h4 = 28.0;
  static const double h5 = 24.0;
  static const double h6 = 20.0;
  static const double subtitle1 = 18.0;
  static const double subtitle2 = 16.0;
  static const double body1 = 16.0;
  static const double body2 = 14.0;
  static const double caption = 12.0;
  static const double button = 16.0;
  static const double overline = 10.0;
  static const double small = 11.0;
}

/// App typography configuration
class AppTypography {
  AppTypography._();

  static const String fontFamily = 'Raleway';

  static TextTheme get textTheme => const TextTheme(
          displayLarge: TextStyle(
            fontSize: AppFontSizes.h1,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
            letterSpacing: -0.5,
          ),
          displayMedium: TextStyle(
            fontSize: AppFontSizes.h2,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
            letterSpacing: -0.5,
          ),
          displaySmall: TextStyle(
            fontSize: AppFontSizes.h3,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
          headlineLarge: TextStyle(
            fontSize: AppFontSizes.h4,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
          headlineMedium: TextStyle(
            fontSize: AppFontSizes.h5,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
          headlineSmall: TextStyle(
            fontSize: AppFontSizes.h6,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
          titleLarge: TextStyle(
            fontSize: AppFontSizes.subtitle1,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
          titleMedium: TextStyle(
            fontSize: AppFontSizes.subtitle2,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
          titleSmall: TextStyle(
            fontSize: AppFontSizes.body2,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
          bodyLarge: TextStyle(
            fontSize: AppFontSizes.body1,
            fontWeight: FontWeight.normal,
            color: AppColors.textSecondary,
          ),
          bodyMedium: TextStyle(
            fontSize: AppFontSizes.body2,
            fontWeight: FontWeight.normal,
            color: AppColors.textSecondary,
          ),
          bodySmall: TextStyle(
            fontSize: AppFontSizes.caption,
            fontWeight: FontWeight.normal,
            color: AppColors.textHint,
          ),
          labelLarge: TextStyle(
            fontSize: AppFontSizes.button,
            fontWeight: FontWeight.w600,
            color: AppColors.white,
          ),
          labelMedium: TextStyle(
            fontSize: AppFontSizes.body2,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
          labelSmall: TextStyle(
            fontSize: AppFontSizes.overline,
            fontWeight: FontWeight.w500,
            color: AppColors.textHint,
            letterSpacing: 0.5,
          ),
        );
}
