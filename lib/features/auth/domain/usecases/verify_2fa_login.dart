import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/entities.dart';
import '../repositories/auth_repository.dart';

/// Parameters for 2FA verification during login.
class Verify2FALoginParams {
  const Verify2FALoginParams({
    required this.twoFactorToken,
    required this.twoFactorCode,
    this.ipAddress,
  });

  /// Temporary token received from login when 2FA is required.
  final String twoFactorToken;

  /// 6-8 character code from authenticator app or backup code.
  final String twoFactorCode;

  /// IP address of the user.
  final String? ipAddress;
}

/// Use case for verifying 2FA code during login.
class Verify2FALogin {
  const Verify2FALogin(this._repo);

  final AuthRepository _repo;

  Future<Either<Failure, LoginEntity>> call(Verify2FALoginParams params) async {
    if (params.twoFactorToken.isEmpty) {
      return left(
        const Failure.generic(message: 'Two-factor token is required'),
      );
    }

    if (params.twoFactorCode.isEmpty) {
      return left(
        const Failure.generic(message: 'Verification code is required'),
      );
    }

    // Validate code format (6-8 digits for TOTP or backup code)
    final String code = params.twoFactorCode.trim();
    if (code.length < 6 || code.length > 8) {
      return left(
        const Failure.generic(
          message: 'Verification code must be 6-8 characters',
        ),
      );
    }

    return _repo.verify2FA(
      twoFactorToken: params.twoFactorToken,
      twoFactorCode: code,
      ipAddress: params.ipAddress,
    );
  }
}
