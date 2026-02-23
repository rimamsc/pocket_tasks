import 'package:dartz/dartz.dart';

import '../../../../core/common/entities/auth_tokens_entity.dart';
import '../../../../core/errors/failure.dart';
import '../repositories/auth_repository.dart';

/// Use case for refreshing authentication tokens.
class RefreshToken {
  const RefreshToken(this._repo);

  final AuthRepository _repo;

  Future<Either<Failure, AuthTokensEntity>> call({required String refreshToken}) async {
    if (refreshToken.isEmpty) {
      return left(const Failure.generic(message: 'Refresh token is required'));
    }

    return _repo.refreshToken(refreshToken: refreshToken);
  }
}
