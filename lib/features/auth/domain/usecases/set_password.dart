import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/entities.dart';
import '../repositories/auth_repository.dart';

/// Parameters for setting password.
class SetPasswordParams {
  const SetPasswordParams({
    required this.passwordSetupToken,
    required this.password,
    required this.deviceId,
    required this.deviceName,
    required this.deviceType,
  });

  final String passwordSetupToken;
  final String password;
  final String deviceId;
  final String deviceName;
  final String deviceType;
}

/// Use case for setting password for existing customers.
class SetPassword {
  const SetPassword(this._repo);

  final AuthRepository _repo;

  Future<Either<Failure, VerifyOtpEntity>> call(SetPasswordParams params) async {
    if (params.passwordSetupToken.isEmpty) {
      return left(
        const Failure.generic(message: 'Password setup token is required'),
      );
    }

    if (!_isValidPassword(params.password)) {
      return left(
        const Failure.generic(
          message:
              'Password must be at least 8 characters with uppercase, lowercase, number, and special character',
        ),
      );
    }

    if (params.deviceId.isEmpty) {
      return left(const Failure.generic(message: 'Device ID is required'));
    }

    return _repo.setPassword(
      passwordSetupToken: params.passwordSetupToken,
      password: params.password,
      deviceId: params.deviceId,
      deviceName: params.deviceName,
      deviceType: params.deviceType,
    );
  }

  bool _isValidPassword(String password) {
    if (password.length < 8) {
      return false;
    }
    if (!password.contains(RegExp('[A-Z]'))) {
      return false;
    }
    if (!password.contains(RegExp('[a-z]'))) {
      return false;
    }
    if (!password.contains(RegExp('[0-9]'))) {
      return false;
    }
    if (!password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return false;
    }
    return true;
  }
}
