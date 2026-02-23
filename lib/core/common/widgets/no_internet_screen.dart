import 'package:flutter/material.dart';
import 'package:pocket_tasks/core/constants/app_strings.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme_config.dart';
import 'app_button.dart';

/// Full screen widget shown when the app starts without internet connection.
///
/// This screen displays a message to the user that their device has no internet
/// connection and provides a retry button to check connectivity again.
class NoInternetScreen extends StatelessWidget {
  const NoInternetScreen({
    required this.onRetry,
    this.isRetrying = false,
    super.key,
  });

  /// Callback when the user taps the retry button.
  final VoidCallback onRetry;

  /// Whether a connectivity check is currently in progress.
  final bool isRetrying;

  @override
  Widget build(BuildContext context) {
    final AppThemeData theme = AppThemeConfig.themeOf(context);
    final bool isDark = AppThemeConfig.isDarkMode(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Spacer(),
              // Icon
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.white.withValues(alpha: 0.1)
                      : AppColors.danger.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.wifi_off_rounded,
                  size: 56,
                  color: isDark ? AppColors.white : AppColors.danger,
                ),
              ),
              const SizedBox(height: 32),
              // Title
              Text(
                AppStrings.noInternetConnection,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: theme.titleColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              // Subtitle
              Text(
                AppStrings.noInternetMessage,
                style: TextStyle(
                  fontSize: 16,
                  color: theme.subtitleColor,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
              // Retry button
              AppButton(
                onPressed: onRetry,
                loading: isRetrying,
                child: Text(
                  AppStrings.tryAgain,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
