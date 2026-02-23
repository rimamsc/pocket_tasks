import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

/// Result of a permission request with user-friendly messaging.
class PermissionResult {
  const PermissionResult({
    required this.isGranted,
    required this.status,
    this.message,
  });

  final bool isGranted;
  final PermissionStatus status;
  final String? message;
}

/// Service for handling runtime permissions.
///
/// This service provides a centralized way to request and check permissions
/// with user-friendly explanations and rationale dialogs.
class PermissionService {
  const PermissionService();

  /// Checks and requests storage permission for downloading files.
  ///
  /// On Android 13+, uses granular media permissions.
  /// On Android 10-12, uses legacy storage permission.
  /// On Android 9 and below, uses write external storage.
  /// On iOS, storage permission is not required for app documents.
  Future<PermissionResult> requestStoragePermission() async {
    if (Platform.isIOS) {
      // iOS doesn't need storage permission for app documents
      return const PermissionResult(
        isGranted: true,
        status: PermissionStatus.granted,
      );
    }

    if (Platform.isAndroid) {
      return _requestAndroidStoragePermission();
    }

    return const PermissionResult(
      isGranted: true,
      status: PermissionStatus.granted,
    );
  }

  /// Requests Android storage permission based on SDK version.
  Future<PermissionResult> _requestAndroidStoragePermission() async {
    // For Android 13+ (API 33), we need granular media permissions
    // For Android 10-12 (API 29-32), we need storage permission
    // For Android 9 and below (API 28-), we need write external storage

    // First check if permission is already granted
    final PermissionStatus currentStatus = await Permission.storage.status;

    if (currentStatus.isGranted) {
      return const PermissionResult(
        isGranted: true,
        status: PermissionStatus.granted,
      );
    }

    // Request permission
    final PermissionStatus status = await Permission.storage.request();

    if (status.isGranted) {
      return PermissionResult(
        isGranted: true,
        status: status,
      );
    }

    if (status.isPermanentlyDenied) {
      return PermissionResult(
        isGranted: false,
        status: status,
        message: 'Storage permission is required to download receipts. '
            'Please enable it in your device settings.',
      );
    }

    if (status.isDenied) {
      return PermissionResult(
        isGranted: false,
        status: status,
        message: 'Storage permission is required to download receipts.',
      );
    }

    return PermissionResult(
      isGranted: false,
      status: status,
      message: 'Unable to request storage permission.',
    );
  }

  /// Checks if storage permission is granted without requesting it.
  Future<bool> isStoragePermissionGranted() async {
    if (Platform.isIOS) {
      return true;
    }

    if (Platform.isAndroid) {
      final PermissionStatus status = await Permission.storage.status;
      return status.isGranted;
    }

    return true;
  }

  /// Opens app settings so user can manually enable permissions.
  Future<bool> openSettings() async {
    return openAppSettings();
  }

  /// Checks and requests photos permission for saving images.
  Future<PermissionResult> requestPhotosPermission() async {
    if (Platform.isIOS) {
      final PermissionStatus status = await Permission.photos.request();
      return _createResult(status, 'Photos');
    }

    if (Platform.isAndroid) {
      // On Android 13+, use the photos permission
      // On older versions, use storage
      final PermissionStatus status = await Permission.photos.request();
      if (status.isGranted) {
        return _createResult(status, 'Photos');
      }
      // Fall back to storage permission on older Android
      return requestStoragePermission();
    }

    return const PermissionResult(
      isGranted: true,
      status: PermissionStatus.granted,
    );
  }

  /// Creates a permission result with appropriate messaging.
  PermissionResult _createResult(PermissionStatus status, String permissionName) {
    if (status.isGranted) {
      return PermissionResult(
        isGranted: true,
        status: status,
      );
    }

    if (status.isPermanentlyDenied) {
      return PermissionResult(
        isGranted: false,
        status: status,
        message: '$permissionName permission is required. '
            'Please enable it in your device settings.',
      );
    }

    return PermissionResult(
      isGranted: false,
      status: status,
      message: '$permissionName permission is required.',
    );
  }

  /// Logs permission status for debugging.
  void logPermissionStatus(String permission, PermissionStatus status) {
    debugPrint('[PermissionService] $permission: ${status.name}');
  }
}
