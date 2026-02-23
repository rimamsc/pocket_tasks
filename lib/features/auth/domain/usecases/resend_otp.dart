import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/entities.dart';
import '../repositories/auth_repository.dart';

/// Use case for resending OTP.
class ResendOtp {
  const ResendOtp(this._repo);

  final AuthRepository _repo;

  Future<Either<Failure, RegistrationEntity>> call({
    required String registrationToken,
  }) async {
    if (registrationToken.isEmpty) {
      return left(
        const Failure.generic(message: 'Registration token is required'),
      );
    }

    return _repo.resendOtp(registrationToken: registrationToken);
  }
}
