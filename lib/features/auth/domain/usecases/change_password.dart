import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../repositories/auth_repository.dart';

/// Parameters for changing password.
class ChangePasswordParams {
  const ChangePasswordParams({
    required this.currentPassword,
    required this.newPassword,
  });

  final String currentPassword;
  final String newPassword;
}

/// Use case for changing password.
class ChangePassword {
  const ChangePassword(this._repo);

  final AuthRepository _repo;

  Future<Either<Failure, Unit>> call(ChangePasswordParams params) async {
    if (params.currentPassword.isEmpty) {
      return left(
        const Failure.generic(message: 'Current password is required'),
      );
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

    if (params.currentPassword == params.newPassword) {
      return left(
        const Failure.generic(
          message: 'New password must be different from current password',
        ),
      );
    }

    return _repo.changePassword(
      currentPassword: params.currentPassword,
      newPassword: params.newPassword,
    );
  }

  bool _isValidPassword(String password) {
    if (password.length < 8) {
      return false;
    }
    if (password.length > 128) {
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
    // API requires: @$!%*?&
    if (!RegExp(r'[@$!%*?&]').hasMatch(password)) {
      return false;
    }
    return true;
  }
}
