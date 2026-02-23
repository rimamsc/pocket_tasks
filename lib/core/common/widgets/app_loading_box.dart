import 'package:flutter/material.dart';

import '../../theme/app_theme_config.dart';
import 'loading_logo.dart';

/// A loading overlay widget that displays the LoadingLogo over its child
/// with a semi-transparent background when loading is active
class AppLoadingBox extends StatelessWidget {
  const AppLoadingBox({
    super.key,
    required this.child,
    this.backgroundColor,
    this.loaderColor,
    this.loaderSize,
    this.loadingProgress,
    this.loading = false,
    this.message,
  });

  /// The child widget to display under the loading overlay
  final Widget child;

  /// Whether the loading overlay is visible
  final bool loading;

  /// Custom background color for the overlay
  final Color? backgroundColor;

  /// Optional progress value (0.0 to 1.0) for determinate progress
  final double? loadingProgress;

  /// Custom color for the loader
  final Color? loaderColor;

  /// Custom size for the loader
  final double? loaderSize;

  /// Optional message to display below the loader
  final String? message;

  @override
  Widget build(BuildContext context) {
    final AppThemeData theme = AppThemeConfig.themeOf(context);

    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        child,
        Positioned.fill(
          child: IgnorePointer(
            ignoring: !loading,
            child: AnimatedOpacity(
              opacity: loading ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: backgroundColor ??
                      theme.scaffoldBackgroundColor.withValues(alpha: 0.85),
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      LoadingLogo(
                        progress: loadingProgress,
                        color: loaderColor ?? theme.primaryColor,
                        height: loaderSize ?? 70,
                        width: loaderSize ?? 70,
                        logoSize: (loaderSize ?? 70) * 0.35,
                      ),
                      if (message != null) ...<Widget>[
                        const SizedBox(height: 20),
                        Text(
                          message!,
                          style: TextStyle(
                            color: theme.bodyTextColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// A full-screen loading overlay with the animated logo
class AppAnimatedLoadingScreen extends StatelessWidget {
  const AppAnimatedLoadingScreen({
    super.key,
    this.message,
    this.loaderColor,
    this.loaderSize,
    this.backgroundColor,
  });

  final String? message;
  final Color? loaderColor;
  final double? loaderSize;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final AppThemeData theme = AppThemeConfig.themeOf(context);

    return Scaffold(
      backgroundColor: backgroundColor ?? theme.scaffoldBackgroundColor,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            LoadingLogo(
              color: loaderColor ?? theme.primaryColor,
              height: loaderSize ?? 80,
              width: loaderSize ?? 80,
              logoSize: (loaderSize ?? 80) * 0.35,
            ),
            if (message != null) ...<Widget>[
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  message!,
                  style: TextStyle(
                    color: theme.captionColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A dialog-style loading indicator with the animated logo
class AppLoadingDialog extends StatelessWidget {
  const AppLoadingDialog({
    super.key,
    this.message,
    this.loaderColor,
  });

  final String? message;
  final Color? loaderColor;

  /// Shows the loading dialog
  static Future<void> show(
    BuildContext context, {
    String? message,
    Color? loaderColor,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black54,
      builder: (BuildContext context) => AppLoadingDialog(
        message: message,
        loaderColor: loaderColor,
      ),
    );
  }

  /// Hides the loading dialog
  static void hide(BuildContext context) {
    Navigator.of(context, rootNavigator: true).pop();
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeData theme = AppThemeConfig.themeOf(context);

    return PopScope(
      canPop: false,
      child: Center(
        child: Container(
          margin: const EdgeInsets.all(32),
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: theme.dialogBackgroundColor,
            borderRadius: BorderRadius.circular(16),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.15),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              LoadingLogo(
                color: loaderColor ?? theme.primaryColor,
              ),
              if (message != null) ...<Widget>[
                const SizedBox(height: 20),
                Text(
                  message!,
                  style: TextStyle(
                    color: theme.bodyTextColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
