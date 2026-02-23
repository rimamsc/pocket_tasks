import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Collection of beautiful page transition animations for navigation
class AppPageTransitions {
  AppPageTransitions._();

  /// Default transition duration
  static const Duration defaultDuration = Duration(milliseconds: 350);

  /// Fast transition duration
  static const Duration fastDuration = Duration(milliseconds: 250);

  /// Slow transition duration (for special pages)
  static const Duration slowDuration = Duration(milliseconds: 500);
}

/// A smooth fade transition with optional scale effect
CustomTransitionPage<T> buildFadeTransitionPage<T>({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
  Duration duration = const Duration(milliseconds: 300),
  bool withScale = false,
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    transitionsBuilder: (
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      Widget child,
    ) {
      final Animation<double> fadeAnimation = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOut,
      );

      if (withScale) {
        final Animation<double> scaleAnimation = Tween<double>(
          begin: 0.95,
          end: 1.0,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        ));

        return FadeTransition(
          opacity: fadeAnimation,
          child: ScaleTransition(
            scale: scaleAnimation,
            child: child,
          ),
        );
      }

      return FadeTransition(
        opacity: fadeAnimation,
        child: child,
      );
    },
  );
}

/// A slide-up transition that pushes content from the bottom
/// Perfect for modal-like pages and detail screens
CustomTransitionPage<T> buildSlideUpTransitionPage<T>({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
  Duration duration = const Duration(milliseconds: 350),
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    transitionsBuilder: (
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      Widget child,
    ) {
      final Animation<Offset> slideAnimation = Tween<Offset>(
        begin: const Offset(0.0, 0.15),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      ));

      final Animation<double> fadeAnimation = Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: animation,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ));

      return FadeTransition(
        opacity: fadeAnimation,
        child: SlideTransition(
          position: slideAnimation,
          child: child,
        ),
      );
    },
  );
}

/// A horizontal slide transition for forward/back navigation
/// Perfect for multi-step flows (registration, investment, etc.)
CustomTransitionPage<T> buildSlideHorizontalTransitionPage<T>({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
  Duration duration = const Duration(milliseconds: 350),
  bool slideFromRight = true,
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    transitionsBuilder: (
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      Widget child,
    ) {
      final double beginOffset = slideFromRight ? 0.2 : -0.2;

      final Animation<Offset> slideAnimation = Tween<Offset>(
        begin: Offset(beginOffset, 0.0),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      ));

      final Animation<double> fadeAnimation = Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: animation,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ));

      // Secondary animation for the page being covered
      final Animation<Offset> secondarySlideAnimation = Tween<Offset>(
        begin: Offset.zero,
        end: Offset(slideFromRight ? -0.1 : 0.1, 0.0),
      ).animate(CurvedAnimation(
        parent: secondaryAnimation,
        curve: Curves.easeInOut,
      ));

      return SlideTransition(
        position: secondarySlideAnimation,
        child: FadeTransition(
          opacity: fadeAnimation,
          child: SlideTransition(
            position: slideAnimation,
            child: child,
          ),
        ),
      );
    },
  );
}

/// A zoom-in transition with fade effect
/// Perfect for highlighting important content or success screens
CustomTransitionPage<T> buildZoomTransitionPage<T>({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
  Duration duration = const Duration(milliseconds: 400),
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    transitionsBuilder: (
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      Widget child,
    ) {
      final Animation<double> scaleAnimation = Tween<double>(
        begin: 0.85,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutBack,
      ));

      final Animation<double> fadeAnimation = Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: animation,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ));

      return FadeTransition(
        opacity: fadeAnimation,
        child: ScaleTransition(
          scale: scaleAnimation,
          child: child,
        ),
      );
    },
  );
}

/// A shared axis transition following Material Design guidelines
/// Perfect for tab-like navigation or parallel pages
CustomTransitionPage<T> buildSharedAxisTransitionPage<T>({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
  Duration duration = const Duration(milliseconds: 300),
  SharedAxisTransitionType type = SharedAxisTransitionType.horizontal,
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    transitionsBuilder: (
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      Widget child,
    ) {
      switch (type) {
        case SharedAxisTransitionType.horizontal:
          return _buildHorizontalSharedAxisTransition(
            animation,
            secondaryAnimation,
            child,
          );
        case SharedAxisTransitionType.vertical:
          return _buildVerticalSharedAxisTransition(
            animation,
            secondaryAnimation,
            child,
          );
        case SharedAxisTransitionType.scaled:
          return _buildScaledSharedAxisTransition(
            animation,
            secondaryAnimation,
            child,
          );
      }
    },
  );
}

Widget _buildHorizontalSharedAxisTransition(
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) {
  final Animation<Offset> slideIn = Tween<Offset>(
    begin: const Offset(0.3, 0.0),
    end: Offset.zero,
  ).animate(CurvedAnimation(
    parent: animation,
    curve: Curves.easeOutCubic,
  ));

  final Animation<Offset> slideOut = Tween<Offset>(
    begin: Offset.zero,
    end: const Offset(-0.3, 0.0),
  ).animate(CurvedAnimation(
    parent: secondaryAnimation,
    curve: Curves.easeInCubic,
  ));

  final Animation<double> fadeIn = Tween<double>(
    begin: 0.0,
    end: 1.0,
  ).animate(CurvedAnimation(
    parent: animation,
    curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
  ));

  final Animation<double> fadeOut = Tween<double>(
    begin: 1.0,
    end: 0.0,
  ).animate(CurvedAnimation(
    parent: secondaryAnimation,
    curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
  ));

  return SlideTransition(
    position: slideOut,
    child: FadeTransition(
      opacity: fadeOut,
      child: SlideTransition(
        position: slideIn,
        child: FadeTransition(
          opacity: fadeIn,
          child: child,
        ),
      ),
    ),
  );
}

Widget _buildVerticalSharedAxisTransition(
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) {
  final Animation<Offset> slideIn = Tween<Offset>(
    begin: const Offset(0.0, 0.3),
    end: Offset.zero,
  ).animate(CurvedAnimation(
    parent: animation,
    curve: Curves.easeOutCubic,
  ));

  final Animation<double> fadeIn = Tween<double>(
    begin: 0.0,
    end: 1.0,
  ).animate(CurvedAnimation(
    parent: animation,
    curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
  ));

  return SlideTransition(
    position: slideIn,
    child: FadeTransition(
      opacity: fadeIn,
      child: child,
    ),
  );
}

Widget _buildScaledSharedAxisTransition(
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) {
  final Animation<double> scaleIn = Tween<double>(
    begin: 0.8,
    end: 1.0,
  ).animate(CurvedAnimation(
    parent: animation,
    curve: Curves.easeOutCubic,
  ));

  final Animation<double> scaleOut = Tween<double>(
    begin: 1.0,
    end: 1.1,
  ).animate(CurvedAnimation(
    parent: secondaryAnimation,
    curve: Curves.easeInCubic,
  ));

  final Animation<double> fadeIn = Tween<double>(
    begin: 0.0,
    end: 1.0,
  ).animate(CurvedAnimation(
    parent: animation,
    curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
  ));

  final Animation<double> fadeOut = Tween<double>(
    begin: 1.0,
    end: 0.0,
  ).animate(CurvedAnimation(
    parent: secondaryAnimation,
    curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
  ));

  return ScaleTransition(
    scale: scaleOut,
    child: FadeTransition(
      opacity: fadeOut,
      child: ScaleTransition(
        scale: scaleIn,
        child: FadeTransition(
          opacity: fadeIn,
          child: child,
        ),
      ),
    ),
  );
}

/// Type of shared axis transition
enum SharedAxisTransitionType {
  /// Horizontal shared axis (left to right)
  horizontal,

  /// Vertical shared axis (bottom to top)
  vertical,

  /// Scaled shared axis (zoom in/out)
  scaled,
}

/// No transition - instant navigation
CustomTransitionPage<T> buildNoTransitionPage<T>({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionDuration: Duration.zero,
    reverseTransitionDuration: Duration.zero,
    transitionsBuilder: (
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      Widget child,
    ) {
      return child;
    },
  );
}

/// A container transform transition that expands from a source widget
/// Use this with Hero-like animations for card-to-detail transitions
CustomTransitionPage<T> buildContainerTransformPage<T>({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
  Duration duration = const Duration(milliseconds: 400),
  Color? scrimColor,
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    transitionsBuilder: (
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      Widget child,
    ) {
      final Animation<double> scaleAnimation = Tween<double>(
        begin: 0.92,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutExpo,
      ));

      final Animation<double> fadeAnimation = Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: animation,
        curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
      ));

      return FadeTransition(
        opacity: fadeAnimation,
        child: ScaleTransition(
          scale: scaleAnimation,
          child: child,
        ),
      );
    },
  );
}
