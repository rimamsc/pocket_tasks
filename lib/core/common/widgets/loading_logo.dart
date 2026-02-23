import 'package:flutter/material.dart';

import '../../constants/app_asset_icons.dart';
import '../../theme/app_theme_config.dart';

/// A beautiful animated loading indicator with the app logo at the center
/// surrounded by multiple concentric circular progress indicators
class LoadingLogo extends StatefulWidget {
  const LoadingLogo({
    super.key,
    this.color,
    this.width = 60,
    this.height = 60,
    this.padding,
    this.progress,
    this.logoSize = 20,
  });

  /// The color of the circular progress indicators
  final Color? color;

  /// The width of the loader container
  final double width;

  /// The height of the loader container
  final double height;

  /// Optional progress value (0.0 to 1.0) for determinate progress
  final double? progress;

  /// Optional padding around the loader
  final EdgeInsets? padding;

  /// The size of the logo image
  final double logoSize;

  @override
  State<LoadingLogo> createState() => _LoadingLogoState();
}

class _LoadingLogoState extends State<LoadingLogo>
    with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late AnimationController _scaleController;
  late AnimationController _pulseController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    // Rotation controller for the outer ring
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();

    // Scale controller for the breathing effect
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _scaleAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(
        parent: _scaleController,
        curve: Curves.easeInOut,
      ),
    );
    _scaleController.repeat(reverse: true);

    // Pulse controller for the glow effect
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _pulseAnimation = Tween<double>(begin: 0.3, end: 0.6).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeInOut,
      ),
    );
    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _scaleController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeData theme = AppThemeConfig.themeOf(context);
    final Color loaderColor = widget.color ?? theme.primaryColor;

    return Padding(
      padding: widget.padding ?? EdgeInsets.zero,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: AnimatedBuilder(
          animation: _pulseAnimation,
          builder: (BuildContext context, Widget? child) {
            return Container(
              height: widget.height,
              width: widget.width,
              decoration: BoxDecoration(
                color: loaderColor.withValues(alpha: _pulseAnimation.value * 0.15),
                shape: BoxShape.circle,
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: loaderColor.withValues(alpha: _pulseAnimation.value * 0.3),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: child,
            );
          },
          child: FittedBox(
            child: SizedBox(
              height: widget.height,
              width: widget.width,
              child: Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  // App logo at center (famIcon)
                  Image.asset(
                    AppAssetIcons.famIcon,
                    height: widget.logoSize,
                    width: widget.logoSize,
                  ),

                  // Outer rotating ring
                  RotationTransition(
                    turns: _rotationController,
                    child: SizedBox(
                      height: widget.height * 0.75,
                      width: widget.width * 0.75,
                      child: CircularProgressIndicator(
                        strokeWidth: 1.5,
                        value: widget.progress,
                        backgroundColor: loaderColor.withValues(alpha: 0.1),
                        valueColor: AlwaysStoppedAnimation<Color>(loaderColor),
                      ),
                    ),
                  ),

                  // Middle ring (counter-rotating)
                  RotationTransition(
                    turns: Tween<double>(begin: 1.0, end: 0.0).animate(_rotationController),
                    child: SizedBox(
                      height: widget.height * 0.60,
                      width: widget.width * 0.60,
                      child: CircularProgressIndicator(
                        strokeWidth: 1.0,
                        value: widget.progress,
                        backgroundColor: Colors.transparent,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          loaderColor.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                  ),

                  // Inner ring
                  SizedBox(
                    height: widget.height * 0.48,
                    width: widget.width * 0.48,
                    child: CircularProgressIndicator(
                      strokeWidth: 0.8,
                      value: widget.progress,
                      backgroundColor: Colors.transparent,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        loaderColor.withValues(alpha: 0.25),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A minimal variant of the loading logo for smaller spaces
class LoadingLogoMini extends StatefulWidget {
  const LoadingLogoMini({
    super.key,
    this.color,
    this.size = 24,
  });

  final Color? color;
  final double size;

  @override
  State<LoadingLogoMini> createState() => _LoadingLogoMiniState();
}

class _LoadingLogoMiniState extends State<LoadingLogoMini>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeData theme = AppThemeConfig.themeOf(context);
    final Color loaderColor = widget.color ?? theme.primaryColor;

    return SizedBox(
      height: widget.size,
      width: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Image.asset(
            AppAssetIcons.famIcon,
            height: widget.size * 0.4,
            width: widget.size * 0.4,
          ),
          RotationTransition(
            turns: _controller,
            child: SizedBox(
              height: widget.size,
              width: widget.size,
              child: CircularProgressIndicator(
                strokeWidth: 1.5,
                backgroundColor: loaderColor.withValues(alpha: 0.1),
                valueColor: AlwaysStoppedAnimation<Color>(loaderColor),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
