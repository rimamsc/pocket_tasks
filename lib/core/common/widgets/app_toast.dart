import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

/// Utility class for showing toast notifications across the app.
class AppToast {
  AppToast._();

  /// Shows a toast notification with customizable options.
  static void show({
    required BuildContext context,
    required String message,
    ToastificationType type = ToastificationType.info,
    IconData? icon,
    Duration duration = const Duration(seconds: 5),
    Alignment? alignment,
  }) {
    toastification.show(
      context: context,
      title: Text(message),
      autoCloseDuration: duration,
      type: type,
      style: ToastificationStyle.fillColored,
      alignment: alignment ?? Alignment.topCenter,
      icon: icon != null ? Icon(icon, color: Colors.white) : null,
    );
  }

  /// Shows a success toast notification.
  static void success(BuildContext context, String message) {
    show(
      context: context,
      message: message,
      type: ToastificationType.success,
      icon: Icons.check_circle,
    );
  }

  /// Shows an error toast notification.
  static void error(BuildContext context, String message) {
    show(
      context: context,
      message: message,
      type: ToastificationType.error,
      icon: Icons.error,
    );
  }

  /// Shows a warning toast notification.
  static void warning(BuildContext context, String message) {
    show(
      context: context,
      message: message,
      type: ToastificationType.warning,
      icon: Icons.warning,
    );
  }

  /// Shows an info toast notification.
  static void info(BuildContext context, String message) {
    show(
      context: context,
      message: message,
      icon: Icons.info,
    );
  }
}
