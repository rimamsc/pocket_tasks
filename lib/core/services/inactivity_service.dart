import 'dart:async';

import 'package:flutter/foundation.dart';

/// Callback type for when the session times out due to inactivity.
typedef OnSessionTimeout = void Function();

/// Service that tracks user inactivity and triggers a callback when
/// the session timeout expires.
///
/// Usage:
/// 1. Call [start] when the user logs in
/// 2. Call [recordActivity] whenever the user interacts with the app
/// 3. Call [stop] when the user logs out
/// 4. The [onSessionTimeout] callback will be called when timeout expires
class InactivityService {
  InactivityService({
    this.defaultTimeoutMinutes = 3,
  });

  /// Default timeout in minutes (used if no timeout is set).
  final int defaultTimeoutMinutes;

  /// Current session timeout in minutes.
  int _sessionTimeoutMinutes = 3;

  /// Timer that fires when the session times out.
  Timer? _inactivityTimer;

  /// Callback to be called when session times out.
  OnSessionTimeout? _onSessionTimeout;

  /// Whether the service is currently active (tracking inactivity).
  bool _isActive = false;

  /// Timestamp of the last user activity.
  DateTime? _lastActivityTime;

  /// Whether the service is currently active.
  bool get isActive => _isActive;

  /// Gets the current session timeout in minutes.
  int get sessionTimeoutMinutes => _sessionTimeoutMinutes;

  /// Gets the time remaining until timeout (in seconds).
  /// Returns null if service is not active.
  int? get timeRemainingSeconds {
    if (!_isActive || _lastActivityTime == null) {
      return null;
    }
    final Duration elapsed = DateTime.now().difference(_lastActivityTime!);
    final Duration timeout = Duration(minutes: _sessionTimeoutMinutes);
    final Duration remaining = timeout - elapsed;
    return remaining.inSeconds > 0 ? remaining.inSeconds : 0;
  }

  /// Sets the session timeout duration.
  void setSessionTimeout(int minutes) {
    _sessionTimeoutMinutes = minutes > 0 ? minutes : defaultTimeoutMinutes;

    // If already active, restart the timer with new timeout
    if (_isActive) {
      _restartTimer();
    }
  }

  /// Starts tracking inactivity.
  ///
  /// [onSessionTimeout] - Callback to be called when the session times out.
  void start({required OnSessionTimeout onSessionTimeout}) {
    _onSessionTimeout = onSessionTimeout;
    _isActive = true;
    recordActivity();

    debugPrint('[InactivityService] Started with ${_sessionTimeoutMinutes}min timeout');
  }

  /// Stops tracking inactivity.
  void stop() {
    _isActive = false;
    _cancelTimer();
    _onSessionTimeout = null;
    _lastActivityTime = null;

    debugPrint('[InactivityService] Stopped');
  }

  /// Pauses inactivity tracking (e.g., when app goes to background).
  void pause() {
    _cancelTimer();
    debugPrint('[InactivityService] Paused');
  }

  /// Resumes inactivity tracking (e.g., when app comes to foreground).
  void resume() {
    if (_isActive && _lastActivityTime != null) {
      // Check if timeout has already expired while paused
      final Duration elapsed = DateTime.now().difference(_lastActivityTime!);
      final Duration timeout = Duration(minutes: _sessionTimeoutMinutes);

      if (elapsed >= timeout) {
        // Timeout expired while app was in background
        debugPrint('[InactivityService] Session expired while app was in background');
        _triggerTimeout();
      } else {
        // Resume with remaining time
        final Duration remaining = timeout - elapsed;
        _startTimer(remaining);
        debugPrint('[InactivityService] Resumed with ${remaining.inSeconds}s remaining');
      }
    }
  }

  /// Records user activity and resets the inactivity timer.
  /// Call this method whenever the user interacts with the app.
  void recordActivity() {
    if (!_isActive) {
      return;
    }

    _lastActivityTime = DateTime.now();
    _restartTimer();
  }

  /// Restarts the inactivity timer.
  void _restartTimer() {
    _cancelTimer();
    _startTimer(Duration(minutes: _sessionTimeoutMinutes));
  }

  /// Starts the inactivity timer with the given duration.
  void _startTimer(Duration duration) {
    _inactivityTimer = Timer(duration, _triggerTimeout);
  }

  /// Cancels the current timer.
  void _cancelTimer() {
    _inactivityTimer?.cancel();
    _inactivityTimer = null;
  }

  /// Triggers the session timeout callback.
  void _triggerTimeout() {
    debugPrint('[InactivityService] Session timeout triggered');
    _cancelTimer();
    _isActive = false;
    _onSessionTimeout?.call();
  }

  /// Disposes of the service and cleans up resources.
  void dispose() {
    stop();
  }
}
