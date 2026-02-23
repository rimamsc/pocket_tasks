import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../repositories/auth_repository.dart';

/// Use case for sending email verification.
class SendEmailVerification {
  const SendEmailVerification(this._repo);

  final AuthRepository _repo;

  Future<Either<Failure, Unit>> call() async {
    return _repo.sendEmailVerification();
  }
}
