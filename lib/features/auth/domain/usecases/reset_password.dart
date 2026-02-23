import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../repositories/auth_repository.dart';

/// Parameters for resetting password.
class ResetPasswordParams {
  const ResetPasswordParams({
    required this.email,
    required this.code,
    required this.newPassword,
  });

  final String email;
  final String code;
  final String newPassword;
}

/// Use case for resetting password with email, code, and new password.
class ResetPassword {
  const ResetPassword(this._repo);

  final AuthRepository _repo;

  Future<Either<Failure, Unit>> call(ResetPasswordParams params) async {
    if (params.email.isEmpty) {
      return left(const Failure.generic(message: 'Email is required'));
    }

    if (params.code.isEmpty) {
      return left(const Failure.generic(message: 'Verification code is required'));
    }

    if (params.code.length != 6 || !RegExp(r'^\d{6}$').hasMatch(params.code)) {
      return left(const Failure.generic(message: 'Please enter a valid 6-digit code'));
    }

    if (params.newPassword.isEmpty) {
      return left(const Failure.generic(message: 'New password is required'));
    }

    if (!_isValidPassword(params.newPassword)) {
      return left(
        const Failure.generic(
          message:
              'Password must be at least 8 characters with uppercase, lowercase, number, and special character',
        ),
      );
    }

    return _repo.resetPassword(
      email: params.email.trim().toLowerCase(),
      code: params.code,
      newPassword: params.newPassword,
    );
  }

  bool _isValidPassword(String password) {
    if (password.length < 8) {
      return false;
    }
    if (!RegExp('[A-Z]').hasMatch(password)) {
      return false;
    }
    if (!RegExp('[a-z]').hasMatch(password)) {
      return false;
    }
    if (!RegExp('[0-9]').hasMatch(password)) {
      return false;
    }
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) {
      return false;
    }
    return true;
  }
}
