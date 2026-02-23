import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/entities.dart';
import '../repositories/auth_repository.dart';

/// Parameters for login.
/// Login with customer ID only.
class LoginParams {
  const LoginParams({
    required this.customerId,
    required this.password,
    required this.deviceId,
    required this.deviceName,
    required this.deviceType,
    this.osVersion,
    this.appVersion,
    this.ipAddress,
  });

  /// User's customer ID
  final String customerId;
  final String password;
  final String deviceId;
  final String deviceName;
  final String deviceType;
  final String? osVersion;
  final String? appVersion;
  final String? ipAddress;
}

/// Use case for user login.
class Login {
  const Login(this._repo);

  final AuthRepository _repo;

  Future<Either<Failure, LoginEntity>> call(LoginParams params) async {
    if (params.customerId.trim().isEmpty) {
      return left(const Failure.generic(message: 'Customer ID is required'));
    }

    if (params.password.isEmpty) {
      return left(const Failure.generic(message: 'Password is required'));
    }

    if (params.deviceId.isEmpty) {
      return left(const Failure.generic(message: 'Device ID is required'));
    }

    return _repo.login(
      customerId: params.customerId.trim(),
      password: params.password,
      deviceId: params.deviceId,
      deviceName: params.deviceName,
      deviceType: params.deviceType,
      osVersion: params.osVersion,
      appVersion: params.appVersion,
      ipAddress: params.ipAddress,
    );
  }
}
