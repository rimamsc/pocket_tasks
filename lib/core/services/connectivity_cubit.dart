import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'connectivity_service.dart';

part 'connectivity_cubit.freezed.dart';
part 'connectivity_state.dart';

/// Cubit for managing connectivity state throughout the app.
///
/// This cubit listens to [ConnectivityService] and emits state changes
/// when the internet connection status changes.
class ConnectivityCubit extends Cubit<ConnectivityState> {
  ConnectivityCubit(this._connectivityService) : super(const ConnectivityState.initial());

  final ConnectivityService _connectivityService;
  StreamSubscription<bool>? _subscription;

  /// Whether this is the first time connectivity is being checked (app startup).
  bool _isFirstCheck = true;

  /// Whether the app started without internet.
  bool get startedWithoutInternet {
    final ConnectivityState currentState = state;
    if (currentState is ConnectivityChecked) {
      return currentState.startedWithoutInternet;
    }
    return false;
  }

  /// Whether the device is currently connected.
  bool get isConnected {
    final ConnectivityState currentState = state;
    if (currentState is ConnectivityChecked) {
      return currentState.isConnected;
    }
    return true; // Assume connected during initial state
  }

  /// Initialize connectivity monitoring.
  ///
  /// Returns the initial connectivity status.
  Future<bool> initialize() async {
    emit(const ConnectivityState.checking());

    final bool isConnected = await _connectivityService.initialize();

    emit(ConnectivityState.checked(
      isConnected: isConnected,
      startedWithoutInternet: !isConnected && _isFirstCheck,
    ));

    _isFirstCheck = false;

    // Listen for connectivity changes
    _subscription = _connectivityService.onConnectivityChanged.listen(_handleConnectivityChange);

    debugPrint('[ConnectivityCubit] Initialized - Connected: $isConnected');

    return isConnected;
  }

  /// Handles connectivity changes from the service.
  void _handleConnectivityChange(bool isConnected) {
    final ConnectivityState currentState = state;

    // Get the startedWithoutInternet flag from current state if available
    bool startedWithoutInternet = false;
    if (currentState is ConnectivityChecked) {
      startedWithoutInternet = currentState.startedWithoutInternet;
    }

    // If internet is now connected and we originally started without it,
    // we can clear the startedWithoutInternet flag
    if (isConnected && startedWithoutInternet) {
      startedWithoutInternet = false;
    }

    emit(ConnectivityState.checked(
      isConnected: isConnected,
      startedWithoutInternet: startedWithoutInternet,
    ));

    debugPrint('[ConnectivityCubit] Connectivity changed - Connected: $isConnected');
  }

  /// Manually check connectivity.
  Future<void> checkConnectivity() async {
    await _connectivityService.checkConnectivity();
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
