import 'dart:async';

import 'package:flutter/material.dart';

/// An animated column that animates its children with staggered fade and slide effects
///
/// Each child will fade in and slide up in sequence, creating a cascading effect
/// that is visually appealing for lists and content sections.
class AppAnimatedColumn extends StatefulWidget {
  const AppAnimatedColumn({
    super.key,
    required this.children,
    this.animationController,
    this.duration = const Duration(milliseconds: 800),
    this.delay,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.mainAxisSize = MainAxisSize.max,
    this.slideDirection = AxisDirection.up,
    this.staggerDelay = 0.15,
    this.slideOffset = 0.3,
  });

  /// External animation controller (if provided, manages animation externally)
  final AnimationController? animationController;

  /// The children widgets to animate
  final List<Widget> children;

  /// Total duration of the animation sequence
  final Duration duration;

  /// Delay before starting the animation
  final Duration? delay;

  /// Main axis alignment for the column
  final MainAxisAlignment mainAxisAlignment;

  /// Cross axis alignment for the column
  final CrossAxisAlignment crossAxisAlignment;

  /// Main axis size for the column
  final MainAxisSize mainAxisSize;

  /// Direction from which items slide in
  final AxisDirection slideDirection;

  /// Stagger delay factor between items (0.0 to 1.0)
  final double staggerDelay;

  /// Offset distance for the slide animation
  final double slideOffset;

  @override
  State<AppAnimatedColumn> createState() => _AppAnimatedColumnState();
}

class _AppAnimatedColumnState extends State<AppAnimatedColumn>
    with SingleTickerProviderStateMixin {
  AnimationController? _animationController;
  Timer? _delayTimer;

  AnimationController get _controller =>
      widget.animationController ?? _animationController!;

  @override
  void initState() {
    super.initState();

    if (widget.animationController == null) {
      _animationController = AnimationController(
        vsync: this,
        duration: widget.duration,
      );

      _delayTimer = Timer(widget.delay ?? Duration.zero, () {
        if (mounted) {
          _animationController?.forward();
        }
      });
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _animationController?.dispose();
    super.dispose();
  }

  Offset _getSlideOffset(int index) {
    switch (widget.slideDirection) {
      case AxisDirection.up:
        return Offset(0.0, index == 0 ? widget.slideOffset * 2 : widget.slideOffset);
      case AxisDirection.down:
        return Offset(0.0, index == 0 ? -widget.slideOffset * 2 : -widget.slideOffset);
      case AxisDirection.left:
        return Offset(widget.slideOffset, 0.0);
      case AxisDirection.right:
        return Offset(-widget.slideOffset, 0.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) {
        return Column(
          mainAxisSize: widget.mainAxisSize,
          crossAxisAlignment: widget.crossAxisAlignment,
          mainAxisAlignment: widget.mainAxisAlignment,
          children: List<Widget>.generate(widget.children.length, (int index) {
            final double itemCount = widget.children.length.toDouble();
            final double start = (index / itemCount) * widget.staggerDelay;
            final double end = start + (1.0 - widget.staggerDelay);

            return FadeTransition(
              opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
                CurvedAnimation(
                  parent: _controller,
                  curve: Interval(
                    start,
                    end.clamp(0.0, 1.0),
                    curve: Curves.easeOut,
                  ),
                ),
              ),
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: _getSlideOffset(index),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(
                    parent: _controller,
                    curve: Interval(
                      start,
                      end.clamp(0.0, 1.0),
                      curve: index == 0
                          ? Curves.fastOutSlowIn
                          : Curves.easeOutCubic,
                    ),
                  ),
                ),
                child: widget.children[index],
              ),
            );
          }),
        );
      },
    );
  }
}

/// An animated row that animates its children with staggered fade and slide effects
class AppAnimatedRow extends StatefulWidget {
  const AppAnimatedRow({
    super.key,
    required this.children,
    this.animationController,
    this.duration = const Duration(milliseconds: 800),
    this.delay,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.mainAxisSize = MainAxisSize.max,
    this.slideFromLeft = true,
    this.staggerDelay = 0.15,
    this.slideOffset = 0.3,
  });

  final AnimationController? animationController;
  final List<Widget> children;
  final Duration duration;
  final Duration? delay;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisSize mainAxisSize;
  final bool slideFromLeft;
  final double staggerDelay;
  final double slideOffset;

  @override
  State<AppAnimatedRow> createState() => _AppAnimatedRowState();
}

class _AppAnimatedRowState extends State<AppAnimatedRow>
    with SingleTickerProviderStateMixin {
  AnimationController? _animationController;
  Timer? _delayTimer;

  AnimationController get _controller =>
      widget.animationController ?? _animationController!;

  @override
  void initState() {
    super.initState();

    if (widget.animationController == null) {
      _animationController = AnimationController(
        vsync: this,
        duration: widget.duration,
      );

      _delayTimer = Timer(widget.delay ?? Duration.zero, () {
        if (mounted) {
          _animationController?.forward();
        }
      });
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _animationController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) {
        return Row(
          mainAxisSize: widget.mainAxisSize,
          crossAxisAlignment: widget.crossAxisAlignment,
          mainAxisAlignment: widget.mainAxisAlignment,
          children: List<Widget>.generate(widget.children.length, (int index) {
            final double itemCount = widget.children.length.toDouble();
            final double start = (index / itemCount) * widget.staggerDelay;
            final double end = start + (1.0 - widget.staggerDelay);
            final double offsetX =
                widget.slideFromLeft ? widget.slideOffset : -widget.slideOffset;

            return FadeTransition(
              opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
                CurvedAnimation(
                  parent: _controller,
                  curve: Interval(
                    start,
                    end.clamp(0.0, 1.0),
                    curve: Curves.easeOut,
                  ),
                ),
              ),
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: Offset(offsetX, 0.0),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(
                    parent: _controller,
                    curve: Interval(
                      start,
                      end.clamp(0.0, 1.0),
                      curve: Curves.easeOutCubic,
                    ),
                  ),
                ),
                child: widget.children[index],
              ),
            );
          }),
        );
      },
    );
  }
}

/// A simple fade-in animation wrapper for any widget
class AppFadeIn extends StatefulWidget {
  const AppFadeIn({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 500),
    this.delay,
    this.curve = Curves.easeOut,
  });

  final Widget child;
  final Duration duration;
  final Duration? delay;
  final Curve curve;

  @override
  State<AppFadeIn> createState() => _AppFadeInState();
}

class _AppFadeInState extends State<AppFadeIn>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  Timer? _delayTimer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: widget.curve),
    );

    _delayTimer = Timer(widget.delay ?? Duration.zero, () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: widget.child,
    );
  }
}

/// A slide-up fade-in animation wrapper for any widget
class AppSlideIn extends StatefulWidget {
  const AppSlideIn({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 600),
    this.delay,
    this.curve = Curves.easeOutCubic,
    this.direction = AxisDirection.up,
    this.offset = 0.3,
  });

  final Widget child;
  final Duration duration;
  final Duration? delay;
  final Curve curve;
  final AxisDirection direction;
  final double offset;

  @override
  State<AppSlideIn> createState() => _AppSlideInState();
}

class _AppSlideInState extends State<AppSlideIn>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  Timer? _delayTimer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: widget.curve),
    );

    _slideAnimation = Tween<Offset>(
      begin: _getStartOffset(),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: widget.curve),
    );

    _delayTimer = Timer(widget.delay ?? Duration.zero, () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  Offset _getStartOffset() {
    switch (widget.direction) {
      case AxisDirection.up:
        return Offset(0.0, widget.offset);
      case AxisDirection.down:
        return Offset(0.0, -widget.offset);
      case AxisDirection.left:
        return Offset(widget.offset, 0.0);
      case AxisDirection.right:
        return Offset(-widget.offset, 0.0);
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: widget.child,
      ),
    );
  }
}

/// A scale-in fade animation wrapper for any widget
class AppScaleIn extends StatefulWidget {
  const AppScaleIn({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 500),
    this.delay,
    this.curve = Curves.easeOutBack,
    this.beginScale = 0.8,
  });

  final Widget child;
  final Duration duration;
  final Duration? delay;
  final Curve curve;
  final double beginScale;

  @override
  State<AppScaleIn> createState() => _AppScaleInState();
}

class _AppScaleInState extends State<AppScaleIn>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  Timer? _delayTimer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _scaleAnimation = Tween<double>(begin: widget.beginScale, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: widget.curve),
    );

    _delayTimer = Timer(widget.delay ?? Duration.zero, () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: widget.child,
      ),
    );
  }
}
