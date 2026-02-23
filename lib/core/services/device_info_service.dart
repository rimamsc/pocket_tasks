import 'dart:io';

import 'package:dart_ipify/dart_ipify.dart';
import 'package:device_info_plus/device_info_plus.dart';

/// Data class containing device information.
class DeviceInfoData {
  const DeviceInfoData({
    required this.deviceId,
    required this.deviceName,
    required this.deviceType,
    this.osVersion,
    this.ipAddress,
  });

  final String deviceId;
  final String deviceName;
  final String deviceType;
  final String? osVersion;
  final String? ipAddress;
}

/// Service for retrieving device information.
class DeviceInfoService {
  DeviceInfoService() : _deviceInfo = DeviceInfoPlugin();

  final DeviceInfoPlugin _deviceInfo;
  DeviceInfoData? _cachedInfo;

  /// Gets the current device information.
  /// Results are cached after the first call for performance.
  Future<DeviceInfoData> getDeviceInfo() async {
    if (_cachedInfo != null) {
      return _cachedInfo!;
    }

    String deviceId = '';
    String deviceName = '';
    String deviceType = '';
    String? osVersion;
    String? ipAddress;

    if (Platform.isAndroid) {
      final AndroidDeviceInfo androidInfo = await _deviceInfo.androidInfo;
      deviceId = androidInfo.id;
      deviceName = '${androidInfo.brand} ${androidInfo.model}';
      deviceType = 'android';
      osVersion = 'Android ${androidInfo.version.release}';
    } else if (Platform.isIOS) {
      final IosDeviceInfo iosInfo = await _deviceInfo.iosInfo;
      deviceId = iosInfo.identifierForVendor ?? '';
      deviceName = iosInfo.name;
      deviceType = 'ios';
      osVersion = '${iosInfo.systemName} ${iosInfo.systemVersion}';
    }

    // Get public IP address
    ipAddress = await getIpAddress();

    _cachedInfo = DeviceInfoData(
      deviceId: deviceId,
      deviceName: deviceName,
      deviceType: deviceType,
      osVersion: osVersion,
      ipAddress: ipAddress,
    );

    return _cachedInfo!;
  }

  /// Gets just the device ID.
  Future<String> getDeviceId() async {
    final DeviceInfoData info = await getDeviceInfo();
    return info.deviceId;
  }

  /// Gets the public IP address of the device.
  /// Returns null if unable to fetch.
  Future<String?> getIpAddress() async {
    try {
      final String ipv4 = await Ipify.ipv4();
      return ipv4;
    } catch (_) {
      return null;
    }
  }

  /// Clears the cached device info.
  void clearCache() {
    _cachedInfo = null;
  }
}
