import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

/// Callback type for connectivity status changes.
typedef OnConnectivityChanged = void Function(bool isConnected);

/// Service that monitors internet connectivity and notifies listeners
/// when the connection status changes.
///
/// Usage:
/// 1. Call [initialize] at app startup
/// 2. Use [isConnected] to check current status
/// 3. Listen to [onConnectivityChanged] stream for updates
/// 4. Call [dispose] when the service is no longer needed
class ConnectivityService {
  ConnectivityService();

  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _subscription;

  /// Controller for broadcasting connectivity changes.
  final StreamController<bool> _connectivityController = StreamController<bool>.broadcast();

  /// Stream of connectivity status changes.
  Stream<bool> get onConnectivityChanged => _connectivityController.stream;

  /// Current connectivity status.
  bool _isConnected = true;

  /// Whether the service has been initialized.
  bool _isInitialized = false;

  /// Whether the device currently has internet connectivity.
  bool get isConnected => _isConnected;

  /// Whether the service has been initialized.
  bool get isInitialized => _isInitialized;

  /// Initializes the connectivity service and starts monitoring.
  ///
  /// Returns the initial connectivity status.
  Future<bool> initialize() async {
    if (_isInitialized) {
      return _isConnected;
    }

    // Check initial connectivity
    final List<ConnectivityResult> result = await _connectivity.checkConnectivity();
    _isConnected = _hasInternetConnection(result);
    _isInitialized = true;

    debugPrint('[ConnectivityService] Initialized with status: ${_isConnected ? "Connected" : "Disconnected"}');

    // Start listening for changes
    _subscription = _connectivity.onConnectivityChanged.listen(_handleConnectivityChange);

    return _isConnected;
  }

  /// Checks the current connectivity status.
  Future<bool> checkConnectivity() async {
    final List<ConnectivityResult> result = await _connectivity.checkConnectivity();
    final bool hasConnection = _hasInternetConnection(result);

    if (hasConnection != _isConnected) {
      _isConnected = hasConnection;
      _connectivityController.add(_isConnected);
    }

    return _isConnected;
  }

  /// Handles connectivity changes from the platform.
  void _handleConnectivityChange(List<ConnectivityResult> result) {
    final bool hasConnection = _hasInternetConnection(result);

    debugPrint('[ConnectivityService] Connectivity changed: ${hasConnection ? "Connected" : "Disconnected"} (types: $result)');

    if (hasConnection != _isConnected) {
      _isConnected = hasConnection;
      _connectivityController.add(_isConnected);
    }
  }

  /// Determines if the device has an internet connection based on connectivity results.
  bool _hasInternetConnection(List<ConnectivityResult> results) {
    // No results means no connectivity
    if (results.isEmpty) {
      return false;
    }

    // Check if any of the results indicate internet connectivity
    for (final ConnectivityResult result in results) {
      switch (result) {
        case ConnectivityResult.wifi:
        case ConnectivityResult.mobile:
        case ConnectivityResult.ethernet:
        case ConnectivityResult.vpn:
          return true;
        case ConnectivityResult.bluetooth:
        case ConnectivityResult.none:
        case ConnectivityResult.other:
          continue;
      }
    }

    return false;
  }

  /// Disposes of the service and cleans up resources.
  void dispose() {
    _subscription?.cancel();
    _subscription = null;
    _connectivityController.close();
    _isInitialized = false;

    debugPrint('[ConnectivityService] Disposed');
  }
}
