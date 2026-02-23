import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../repositories/auth_repository.dart';

/// Use case for user logout.
class Logout {
  const Logout(this._repo);

  final AuthRepository _repo;

  Future<Either<Failure, Unit>> call({String? refreshToken}) async {
    return _repo.logout(refreshToken: refreshToken);
  }
}
