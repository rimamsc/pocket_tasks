import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../repositories/auth_repository.dart';

/// Use case for requesting password reset.
class ForgotPassword {
  const ForgotPassword(this._repo);

  final AuthRepository _repo;

  Future<Either<Failure, Unit>> call({required String email}) async {
    if (email.isEmpty) {
      return left(
        const Failure.generic(message: 'Email is required to reset password'),
      );
    }

    if (!_isValidEmail(email)) {
      return left(
        const Failure.generic(message: 'Please enter a valid email address'),
      );
    }

    return _repo.forgotPassword(email: email.trim().toLowerCase());
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
}
