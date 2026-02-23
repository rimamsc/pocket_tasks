import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app_routes.dart';

/// Provider for tab navigation history
/// Allows tab screens to navigate back to the previous tab
class TabNavigationProvider extends InheritedWidget {
  const TabNavigationProvider({
    required super.child,
    required this.tabHistory,
    required this.onNavigateToPreviousTab,
    super.key,
  });

  final List<int> tabHistory;
  final VoidCallback onNavigateToPreviousTab;

  static TabNavigationProvider? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<TabNavigationProvider>();
  }

  /// Check if we can navigate to a previous tab
  bool get canNavigateToPreviousTab => tabHistory.length > 1;

  /// Get the previous tab index
  int? get previousTabIndex => tabHistory.length > 1 ? tabHistory[tabHistory.length - 2] : null;

  @override
  bool updateShouldNotify(TabNavigationProvider oldWidget) {
    return tabHistory != oldWidget.tabHistory;
  }
}

/// Mixin for main tabs that need custom back navigation
mixin TabBackNavigationMixin {
  /// Handle back button press for tab screens
  /// Returns true if handled (navigated to previous tab), false otherwise
  static bool handleBack(BuildContext context) {
    final TabNavigationProvider? provider = TabNavigationProvider.of(context);
    if (provider != null && provider.canNavigateToPreviousTab) {
      provider.onNavigateToPreviousTab();
      return true;
    }
    return false;
  }

  /// Navigate back - tries to go to previous tab first, then falls back to pop
  static void navigateBack(BuildContext context) {
    if (!handleBack(context)) {
      // Fallback to go_router pop if no previous tab
      if (context.canPop()) {
        context.pop();
      } else {
        // If nothing to pop, go to home
        context.goNamed(AppRoutes.home.name);
      }
    }
  }
}
