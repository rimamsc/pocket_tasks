import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/entities.dart';
import '../repositories/auth_repository.dart';

/// Use case for verifying OTP during registration.
class VerifyOtp {
  const VerifyOtp(this._repo);

  final AuthRepository _repo;

  Future<Either<Failure, VerifyOtpEntity>> call({
    required String registrationToken,
    required String otp,
  }) async {
    if (registrationToken.isEmpty) {
      return left(
        const Failure.generic(message: 'Registration token is required'),
      );
    }

    if (otp.isEmpty) {
      return left(const Failure.generic(message: 'OTP is required'));
    }

    if (otp.length != 6) {
      return left(const Failure.generic(message: 'OTP must be 6 digits'));
    }

    if (!RegExp(r'^\d{6}$').hasMatch(otp)) {
      return left(const Failure.generic(message: 'OTP must contain only digits'));
    }

    return _repo.verifyOtp(registrationToken: registrationToken, otp: otp);
  }
}
