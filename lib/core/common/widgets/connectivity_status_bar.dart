import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

/// A status bar widget that appears at the top of the screen when
/// internet connectivity is lost.
///
/// The bar animates its height to push content down when shown,
/// and collapses when hidden.
class ConnectivityStatusBar extends StatefulWidget {
  const ConnectivityStatusBar({
    required this.isConnected,
    super.key,
  });

  /// Whether the device currently has internet connectivity.
  final bool isConnected;

  @override
  State<ConnectivityStatusBar> createState() => _ConnectivityStatusBarState();
}

class _ConnectivityStatusBarState extends State<ConnectivityStatusBar> {
  /// Whether the bar is currently visible.
  bool _isVisible = false;

  /// Whether we should show the "back online" message.
  bool _showingOnlineMessage = false;

  @override
  void initState() {
    super.initState();
    // Show bar initially if not connected
    if (!widget.isConnected) {
      _isVisible = true;
    }
  }

  @override
  void didUpdateWidget(ConnectivityStatusBar oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.isConnected != widget.isConnected) {
      if (!widget.isConnected) {
        // Lost connection - show the offline bar
        setState(() {
          _showingOnlineMessage = false;
          _isVisible = true;
        });
      } else {
        // Regained connection - show "back online" briefly then hide
        setState(() {
          _showingOnlineMessage = true;
        });

        // Hide the bar after showing "back online" message for 2 seconds
        Future<void>.delayed(const Duration(seconds: 2), () {
          if (mounted && widget.isConnected) {
            setState(() {
              _isVisible = false;
            });
          }
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final double topPadding = MediaQuery.of(context).padding.top;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      height: _isVisible ? topPadding + 32 : 0,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: _showingOnlineMessage ? AppColors.success : AppColors.danger,
        boxShadow: _isVisible
            ? <BoxShadow>[
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: _isVisible ? 1.0 : 0.0,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: topPadding + 6,
            bottom: 6,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(
                _showingOnlineMessage ? Icons.wifi_rounded : Icons.wifi_off_rounded,
                color: AppColors.white,
                size: 16,
              ),
              const SizedBox(width: 6),
              Text(
                _showingOnlineMessage ? 'Back Online' : 'No Internet Connection',
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
