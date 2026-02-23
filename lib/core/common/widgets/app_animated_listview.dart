import 'dart:async';

import 'package:flutter/material.dart';

/// An animated ListView that animates its children with staggered fade and slide effects
///
/// Each item will fade in and slide from the specified direction in sequence,
/// creating a cascading effect that is visually appealing for lists.
class AppAnimatedListView extends StatefulWidget {
  const AppAnimatedListView({
    super.key,
    required this.children,
    this.animationController,
    this.duration = const Duration(milliseconds: 800),
    this.delay,
    this.scrollDirection = Axis.vertical,
    this.physics,
    this.shrinkWrap = false,
    this.padding,
    this.staggerDelay = 0.12,
    this.slideOffset = 0.25,
    this.primary,
    this.reverse = false,
    this.clipBehavior = Clip.hardEdge,
  });

  /// External animation controller (if provided, manages animation externally)
  final AnimationController? animationController;

  /// The children widgets to animate
  final List<Widget> children;

  /// Total duration of the animation sequence
  final Duration duration;

  /// Delay before starting the animation
  final Duration? delay;

  /// The axis along which the list scrolls
  final Axis scrollDirection;

  /// Physics for the scroll view
  final ScrollPhysics? physics;

  /// Whether to shrink-wrap the list
  final bool shrinkWrap;

  /// Padding for the list
  final EdgeInsets? padding;

  /// Stagger delay factor between items (0.0 to 1.0)
  final double staggerDelay;

  /// Offset distance for the slide animation
  final double slideOffset;

  /// Whether this is the primary scroll view
  final bool? primary;

  /// Whether to reverse the list
  final bool reverse;

  /// Clip behavior for the list
  final Clip clipBehavior;

  @override
  State<AppAnimatedListView> createState() => _AppAnimatedListViewState();
}

class _AppAnimatedListViewState extends State<AppAnimatedListView>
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
        return ListView(
          scrollDirection: widget.scrollDirection,
          physics: widget.physics,
          shrinkWrap: widget.shrinkWrap,
          padding: widget.padding,
          primary: widget.primary,
          reverse: widget.reverse,
          clipBehavior: widget.clipBehavior,
          children: List<Widget>.generate(widget.children.length, (int index) {
            final double itemCount = widget.children.length.toDouble();
            final double start = (index / itemCount) * widget.staggerDelay;
            final double end = start + (1.0 - widget.staggerDelay);

            final Offset beginOffset = widget.scrollDirection == Axis.vertical
                ? Offset(0.0, index == 0 ? widget.slideOffset * 1.5 : widget.slideOffset)
                : Offset(index == 0 ? widget.slideOffset * 1.5 : widget.slideOffset, 0.0);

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
                  begin: beginOffset,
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

/// An animated SliverList for use with CustomScrollView
class AppAnimatedSliverList extends StatefulWidget {
  const AppAnimatedSliverList({
    super.key,
    required this.children,
    this.animationController,
    this.duration = const Duration(milliseconds: 800),
    this.delay,
    this.staggerDelay = 0.12,
    this.slideOffset = 0.25,
  });

  final AnimationController? animationController;
  final List<Widget> children;
  final Duration duration;
  final Duration? delay;
  final double staggerDelay;
  final double slideOffset;

  @override
  State<AppAnimatedSliverList> createState() => _AppAnimatedSliverListState();
}

class _AppAnimatedSliverListState extends State<AppAnimatedSliverList>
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
        return SliverList(
          delegate: SliverChildBuilderDelegate(
            (BuildContext context, int index) {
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
                    begin: Offset(
                        0.0,
                        index == 0
                            ? widget.slideOffset * 1.5
                            : widget.slideOffset),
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
            },
            childCount: widget.children.length,
          ),
        );
      },
    );
  }
}

/// An animated GridView that animates its children with staggered fade and scale effects
class AppAnimatedGridView extends StatefulWidget {
  const AppAnimatedGridView({
    super.key,
    required this.children,
    required this.crossAxisCount,
    this.animationController,
    this.duration = const Duration(milliseconds: 1000),
    this.delay,
    this.mainAxisSpacing = 0,
    this.crossAxisSpacing = 0,
    this.childAspectRatio = 1.0,
    this.physics,
    this.shrinkWrap = false,
    this.padding,
    this.staggerDelay = 0.08,
    this.primary,
  });

  final AnimationController? animationController;
  final List<Widget> children;
  final int crossAxisCount;
  final Duration duration;
  final Duration? delay;
  final double mainAxisSpacing;
  final double crossAxisSpacing;
  final double childAspectRatio;
  final ScrollPhysics? physics;
  final bool shrinkWrap;
  final EdgeInsets? padding;
  final double staggerDelay;
  final bool? primary;

  @override
  State<AppAnimatedGridView> createState() => _AppAnimatedGridViewState();
}

class _AppAnimatedGridViewState extends State<AppAnimatedGridView>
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
        return GridView.count(
          crossAxisCount: widget.crossAxisCount,
          mainAxisSpacing: widget.mainAxisSpacing,
          crossAxisSpacing: widget.crossAxisSpacing,
          childAspectRatio: widget.childAspectRatio,
          physics: widget.physics,
          shrinkWrap: widget.shrinkWrap,
          padding: widget.padding,
          primary: widget.primary,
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
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.8, end: 1.0).animate(
                  CurvedAnimation(
                    parent: _controller,
                    curve: Interval(
                      start,
                      end.clamp(0.0, 1.0),
                      curve: Curves.easeOutBack,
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
