import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../repositories/auth_repository.dart';

/// Use case for verifying phone with code.
class VerifyPhone {
  const VerifyPhone(this._repo);

  final AuthRepository _repo;

  Future<Either<Failure, Unit>> call({required String code}) async {
    if (code.isEmpty) {
      return left(
        const Failure.generic(message: 'Verification code is required'),
      );
    }

    return _repo.verifyPhone(code: code);
  }
}
