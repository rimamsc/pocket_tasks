part of 'connectivity_cubit.dart';

@freezed
class ConnectivityState with _$ConnectivityState {
  /// Initial state before connectivity is checked.
  const factory ConnectivityState.initial() = ConnectivityInitial;

  /// State while checking connectivity.
  const factory ConnectivityState.checking() = ConnectivityChecking;

  /// State after connectivity has been checked.
  ///
  /// [isConnected] - Whether the device currently has internet.
  /// [startedWithoutInternet] - Whether the app started without internet.
  ///   This is used to determine if we should show the full "No Internet" screen
  ///   versus just the status bar.
  const factory ConnectivityState.checked({
    required bool isConnected,
    @Default(false) bool startedWithoutInternet,
  }) = ConnectivityChecked;
}
