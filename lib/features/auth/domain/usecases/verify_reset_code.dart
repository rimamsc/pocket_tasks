import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../repositories/auth_repository.dart';

/// Parameters for verifying password reset code.
class VerifyResetCodeParams {
  const VerifyResetCodeParams({
    required this.email,
    required this.code,
  });

  final String email;
  final String code;
}

/// Use case for verifying password reset code.
class VerifyResetCode {
  const VerifyResetCode(this._repo);

  final AuthRepository _repo;

  Future<Either<Failure, Unit>> call(VerifyResetCodeParams params) async {
    if (params.email.isEmpty) {
      return left(const Failure.generic(message: 'Email is required'));
    }

    if (params.code.isEmpty) {
      return left(const Failure.generic(message: 'Verification code is required'));
    }

    if (params.code.length != 6 || !RegExp(r'^\d{6}$').hasMatch(params.code)) {
      return left(const Failure.generic(message: 'Please enter a valid 6-digit code'));
    }

    return _repo.verifyResetCode(
      email: params.email.trim().toLowerCase(),
      code: params.code,
    );
  }
}
