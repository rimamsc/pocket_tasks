import 'package:flutter/services.dart';
import 'package:local_auth/error_codes.dart' as auth_error;
import 'package:local_auth/local_auth.dart';

/// Result of a biometric authentication attempt.
class BiometricAuthResult {
  const BiometricAuthResult({
    required this.success,
    this.errorMessage,
  });

  final bool success;
  final String? errorMessage;
}

/// Service for handling biometric authentication.
class BiometricService {
  BiometricService() : _localAuth = LocalAuthentication();

  final LocalAuthentication _localAuth;

  /// Checks if the device supports biometric authentication.
  Future<bool> isDeviceSupported() async {
    return _localAuth.isDeviceSupported();
  }

  /// Checks if biometric authentication is available (device supports it and user has enrolled).
  Future<bool> canCheckBiometrics() async {
    try {
      return await _localAuth.canCheckBiometrics;
    } catch (_) {
      return false;
    }
  }

  /// Gets the list of available biometric types.
  Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      return await _localAuth.getAvailableBiometrics();
    } catch (_) {
      return <BiometricType>[];
    }
  }

  /// Checks if Face ID is available.
  Future<bool> isFaceIdAvailable() async {
    final List<BiometricType> biometrics = await getAvailableBiometrics();
    return biometrics.contains(BiometricType.face);
  }

  /// Checks if fingerprint is available.
  Future<bool> isFingerprintAvailable() async {
    final List<BiometricType> biometrics = await getAvailableBiometrics();
    return biometrics.contains(BiometricType.fingerprint);
  }

  /// Authenticates the user using biometrics.
  /// Returns true if authentication succeeded, false otherwise.
  Future<bool> authenticate({
    String localizedReason = 'Authenticate to login',
  }) async {
    final BiometricAuthResult result = await authenticateWithResult(localizedReason: localizedReason);
    return result.success;
  }

  /// Authenticates the user using biometrics with detailed result.
  /// Returns a [BiometricAuthResult] with success status and optional error message.
  Future<BiometricAuthResult> authenticateWithResult({
    String localizedReason = 'Authenticate to login',
  }) async {
    try {
      final bool canAuthenticate = await canCheckBiometrics() || await isDeviceSupported();
      if (!canAuthenticate) {
        return const BiometricAuthResult(
          success: false,
          errorMessage: 'Biometric authentication is not available on this device',
        );
      }

      final bool authenticated = await _localAuth.authenticate(
        localizedReason: localizedReason,
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );

      if (authenticated) {
        return const BiometricAuthResult(success: true);
      } else {
        return const BiometricAuthResult(
          success: false,
          errorMessage: 'Authentication was cancelled or failed',
        );
      }
    } on PlatformException catch (e) {
      String errorMessage;
      switch (e.code) {
        case auth_error.notEnrolled:
          errorMessage = 'No biometrics enrolled. Please set up Face ID or fingerprint in your device settings.';
        case auth_error.lockedOut:
          errorMessage = 'Biometric authentication is temporarily locked. Please try again later.';
        case auth_error.permanentlyLockedOut:
          errorMessage = 'Biometric authentication is permanently locked. Please use your device passcode.';
        case auth_error.notAvailable:
          errorMessage = 'Biometric authentication is not available on this device.';
        case auth_error.passcodeNotSet:
          errorMessage = 'Please set up a device passcode to use biometric authentication.';
        case auth_error.otherOperatingSystem:
          errorMessage = 'Biometric authentication is not supported on this operating system.';
        default:
          errorMessage = e.message ?? 'An unknown error occurred during biometric authentication.';
      }
      return BiometricAuthResult(success: false, errorMessage: errorMessage);
    } catch (e) {
      return BiometricAuthResult(
        success: false,
        errorMessage: 'An unexpected error occurred: ${e.toString()}',
      );
    }
  }

  /// Gets a user-friendly name for the primary biometric type available.
  Future<String> getBiometricTypeName() async {
    final List<BiometricType> biometrics = await getAvailableBiometrics();
    if (biometrics.contains(BiometricType.face)) {
      return 'Face ID';
    } else if (biometrics.contains(BiometricType.fingerprint)) {
      return 'Fingerprint';
    } else if (biometrics.contains(BiometricType.iris)) {
      return 'Iris';
    }
    return 'Biometric';
  }
}
