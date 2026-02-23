import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../di/app_injection.dart';
import '../../services/connectivity_cubit.dart';
import '../../theme/theme.dart';
import 'connectivity_status_bar.dart';
import 'no_internet_screen.dart';

/// A widget that wraps the app to handle internet connectivity globally.
///
/// This wrapper shows:
/// - A full "No Internet" screen if the app starts without connectivity
/// - A bottom status bar if connectivity is lost while using the app
///
/// Usage:
/// Wrap this widget around your main app content (typically around MaterialApp).
class ConnectivityWrapper extends StatefulWidget {
  const ConnectivityWrapper({
    required this.child,
    super.key,
  });

  final Widget child;

  @override
  State<ConnectivityWrapper> createState() => _ConnectivityWrapperState();
}

class _ConnectivityWrapperState extends State<ConnectivityWrapper> {
  late final ConnectivityCubit _connectivityCubit;
  bool _isRetrying = false;

  @override
  void initState() {
    super.initState();
    _connectivityCubit = di<ConnectivityCubit>();
  }

  Future<void> _handleRetry() async {
    setState(() {
      _isRetrying = true;
    });

    await _connectivityCubit.checkConnectivity();

    if (mounted) {
      setState(() {
        _isRetrying = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ConnectivityCubit, ConnectivityState>(
      bloc: _connectivityCubit,
      builder: (BuildContext context, ConnectivityState state) {
        return state.when(
          initial: () => widget.child,
          checking: () => widget.child,
          checked: (bool isConnected, bool startedWithoutInternet) {
            // If app started without internet and still no connection,
            // show the full "No Internet" screen wrapped in its own MaterialApp
            // since we're outside the main MaterialApp at this point
            if (startedWithoutInternet && !isConnected) {
              return _buildNoInternetApp();
            }

            // Otherwise, show the normal app with a status bar that pushes content down
            // We use Directionality here because this widget is above MaterialApp
            return Directionality(
              textDirection: TextDirection.ltr,
              child: Column(
                children: <Widget>[
                  // Status bar at the top - pushes content down when visible
                  ConnectivityStatusBar(isConnected: isConnected),
                  // Main app content - remove top padding when status bar is visible
                  // to avoid double padding (status bar already handles safe area)
                  Expanded(
                    child: MediaQuery.removePadding(
                      context: context,
                      removeTop: !isConnected,
                      child: widget.child,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  /// Builds the NoInternetScreen wrapped in a MaterialApp.
  /// This is necessary because the ConnectivityWrapper is above MaterialApp
  /// in the widget tree, so we need to provide Material widgets context.
  Widget _buildNoInternetApp() {
    // Get theme mode from ThemeCubit
    final ThemeState themeState = di<ThemeCubit>().state;
    ThemeMode themeMode = ThemeMode.light;

    if (themeState is ThemeLoaded) {
      themeMode = themeState.mode == AppThemeMode.dark ? ThemeMode.dark : ThemeMode.light;
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      home: BlocProvider<ThemeCubit>.value(
        value: di<ThemeCubit>(),
        child: NoInternetScreen(
          onRetry: _handleRetry,
          isRetrying: _isRetrying,
        ),
      ),
    );
  }
}
