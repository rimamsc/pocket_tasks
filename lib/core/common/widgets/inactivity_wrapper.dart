import 'package:flutter/material.dart';

import '../../di/app_injection.dart';
import '../../services/inactivity_service.dart';

/// A widget that wraps the app to detect user interactions and track inactivity.
///
/// This widget uses a [Listener] to detect all pointer events (taps, drags, etc.)
/// and reports them to the [InactivityService].
class InactivityWrapper extends StatefulWidget {
  const InactivityWrapper({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  State<InactivityWrapper> createState() => _InactivityWrapperState();
}

class _InactivityWrapperState extends State<InactivityWrapper> with WidgetsBindingObserver {
  late final InactivityService _inactivityService;

  @override
  void initState() {
    super.initState();
    _inactivityService = di<InactivityService>();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
      case AppLifecycleState.hidden:
        // App is going to background - pause the timer
        _inactivityService.pause();
      case AppLifecycleState.resumed:
        // App is coming to foreground - resume the timer
        _inactivityService.resume();
      case AppLifecycleState.detached:
        // App is about to be terminated - stop the service
        _inactivityService.stop();
    }
  }

  void _onUserActivity() {
    _inactivityService.recordActivity();
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => _onUserActivity(),
      onPointerMove: (_) => _onUserActivity(),
      onPointerUp: (_) => _onUserActivity(),
      child: widget.child,
    );
  }
}
