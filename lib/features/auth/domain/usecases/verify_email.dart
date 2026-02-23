import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../repositories/auth_repository.dart';

/// Use case for verifying email with token.
class VerifyEmail {
  const VerifyEmail(this._repo);

  final AuthRepository _repo;

  Future<Either<Failure, Unit>> call({required String token}) async {
    if (token.isEmpty) {
      return left(
        const Failure.generic(message: 'Verification token is required'),
      );
    }

    return _repo.verifyEmail(token: token);
  }
}
