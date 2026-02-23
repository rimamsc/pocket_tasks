import 'package:flutter/material.dart';

import '../../theme/app_theme_config.dart';
import 'loading_logo.dart';

/// Full screen loading overlay with animated logo
class AppLoadingOverlay extends StatelessWidget {
  const AppLoadingOverlay({required this.isLoading, required this.child, this.message, super.key});

  final bool isLoading;
  final Widget child;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final AppThemeData theme = AppThemeConfig.themeOf(context);

    return Stack(
      children: <Widget>[
        child,
        if (isLoading)
          AnimatedOpacity(
            opacity: isLoading ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 200),
            child: Container(
              color: Colors.black54,
              alignment: Alignment.center,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  LoadingLogo(color: theme.primaryColor),
                  if (message != null) ...<Widget>[
                    const SizedBox(height: 20),
                    Text(
                      message!,
                      style: TextStyle(color: theme.bodyTextColor, fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                  ],
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// Simple loading indicator with animated logo
class AppLoadingIndicator extends StatelessWidget {
  const AppLoadingIndicator({this.color, this.size = 24, super.key});

  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return LoadingLogoMini(color: color, size: size);
  }
}

/// Loading screen with centered animated logo
class AppLoadingScreen extends StatelessWidget {
  const AppLoadingScreen({this.message, super.key});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final AppThemeData theme = AppThemeConfig.themeOf(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            LoadingLogo(color: theme.primaryColor, height: 70, width: 70),
            if (message != null) ...<Widget>[
              const SizedBox(height: 20),
              Text(
                message!,
                style: TextStyle(color: theme.captionColor, fontSize: 14, fontWeight: FontWeight.w500),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
