import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../repositories/auth_repository.dart';

/// Use case for sending phone verification.
class SendPhoneVerification {
  const SendPhoneVerification(this._repo);

  final AuthRepository _repo;

  Future<Either<Failure, Unit>> call() async {
    return _repo.sendPhoneVerification();
  }
}
