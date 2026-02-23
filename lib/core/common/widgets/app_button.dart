import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme_config.dart';
import 'app_border_radius.dart';

/// A customizable button widget with loading state support
class AppButton extends StatelessWidget {
  const AppButton({
    required this.onPressed,
    required this.child,
    this.loading = false,
    this.enabled = true,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.width,
    this.height,
    this.padding,
    this.borderRadius,
    this.elevation = 0,
    super.key,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final bool loading;
  final bool enabled;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final double? width;
  final double? height;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;
  final double elevation;

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = !enabled || loading;

    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: height ?? 48,
        minWidth: width ?? double.infinity,
        maxWidth: width ?? double.infinity,
      ),
      child: ElevatedButton(
        onPressed: isDisabled ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColors.primary,
          foregroundColor: foregroundColor ?? AppColors.white,
          disabledBackgroundColor: (backgroundColor ?? AppColors.primary).withValues(alpha: 0.5),
          disabledForegroundColor: (foregroundColor ?? AppColors.white).withValues(alpha: 0.7),
          elevation: elevation,
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? AppBorderRadius.button,
            side: borderColor != null ? BorderSide(color: borderColor!) : BorderSide.none,
          ),
        ),
        child: loading
            ? SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(foregroundColor ?? AppColors.white),
                ),
              )
            : child,
      ),
    );
  }
}

/// Secondary/Outlined button variant
class AppOutlinedButton extends StatelessWidget {
  const AppOutlinedButton({
    required this.onPressed,
    required this.child,
    this.loading = false,
    this.enabled = true,
    this.foregroundColor,
    this.borderColor,
    this.backgroundColor,
    this.width,
    this.height,
    this.padding,
    this.borderRadius,
    super.key,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final bool loading;
  final bool enabled;
  final Color? foregroundColor;
  final Color? borderColor;
  final Color? backgroundColor;
  final double? width;
  final double? height;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = !enabled || loading;
    final bool isDarkMode = AppThemeConfig.isDarkMode(context);

    // In dark mode, use secondary (brand yellow) color for better visibility
    final Color defaultColor = isDarkMode ? AppColors.secondary : AppColors.primary;
    final Color effectiveForegroundColor = foregroundColor ?? defaultColor;
    final Color effectiveBorderColor = borderColor ?? defaultColor;
    final Color textColor = isDisabled ? effectiveForegroundColor.withValues(alpha: 0.5) : effectiveForegroundColor;

    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: height ?? 48,
        minWidth: width ?? double.infinity,
        maxWidth: width ?? double.infinity,
      ),
      child: OutlinedButton(
        onPressed: isDisabled ? null : onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: effectiveForegroundColor,
          backgroundColor: backgroundColor ?? Colors.transparent,
          disabledForegroundColor: effectiveForegroundColor.withValues(alpha: 0.5),
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          side: BorderSide(color: isDisabled ? effectiveBorderColor.withValues(alpha: 0.5) : effectiveBorderColor),
          shape: RoundedRectangleBorder(borderRadius: borderRadius ?? AppBorderRadius.button),
        ),
        child: loading
            ? SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(effectiveForegroundColor),
                ),
              )
            : DefaultTextStyle.merge(
                style: TextStyle(color: textColor),
                child: IconTheme.merge(
                  data: IconThemeData(color: textColor),
                  child: child,
                ),
              ),
      ),
    );
  }
}

/// Text button variant
class AppTextButton extends StatelessWidget {
  const AppTextButton({
    required this.onPressed,
    required this.child,
    this.foregroundColor,
    this.enabled = true,
    super.key,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final Color? foregroundColor;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: enabled ? onPressed : null,
      style: TextButton.styleFrom(foregroundColor: foregroundColor ?? AppColors.primary),
      child: child,
    );
  }
}
