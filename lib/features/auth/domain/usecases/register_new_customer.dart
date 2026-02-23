import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/entities.dart';
import '../repositories/auth_repository.dart';

/// Parameters for registering a new customer.
class RegisterNewCustomerParams {
  const RegisterNewCustomerParams({
    required this.bvn,
    this.bvnVerificationToken,
    required this.email,
    required this.phone,
    required this.password,
    required this.firstName,
    required this.lastName,
    this.middleName,
    required this.dateOfBirth,
    required this.gender,
    required this.deviceId,
    required this.deviceName,
    required this.deviceType,
    this.ipAddress,
  });

  final String bvn;
  /// Token from BVN verification (valid for 30 minutes)
  final String? bvnVerificationToken;
  final String email;
  final String phone;
  final String password;
  final String firstName;
  final String lastName;
  final String? middleName;
  final String dateOfBirth;
  final String gender;
  final String deviceId;
  final String deviceName;
  final String deviceType;
  final String? ipAddress;
}

/// Use case for registering a new customer.
class RegisterNewCustomer {
  const RegisterNewCustomer(this._repo);

  final AuthRepository _repo;

  Future<Either<Failure, RegistrationEntity>> call(RegisterNewCustomerParams params) async {
    if (params.bvn.isEmpty || params.bvn.length != 11) {
      return left(const Failure.generic(message: 'Valid BVN is required (11 digits)'));
    }

    if (params.email.isEmpty || !_isValidEmail(params.email)) {
      return left(const Failure.generic(message: 'Valid email address is required'));
    }

    if (params.phone.isEmpty) {
      return left(const Failure.generic(message: 'Phone number is required'));
    }

    if (!_isValidPassword(params.password)) {
      return left(
        const Failure.generic(
          message: 'Password must be at least 8 characters with uppercase, lowercase, number, and special character',
        ),
      );
    }

    if (params.firstName.isEmpty) {
      return left(const Failure.generic(message: 'First name is required'));
    }

    if (params.lastName.isEmpty) {
      return left(const Failure.generic(message: 'Last name is required'));
    }

    if (params.dateOfBirth.isEmpty) {
      return left(const Failure.generic(message: 'Date of birth is required'));
    }

    if (params.gender.isEmpty || !<String>['M', 'F'].contains(params.gender)) {
      return left(const Failure.generic(message: 'Valid gender is required'));
    }

    return _repo.registerNewCustomer(
      bvn: params.bvn,
      bvnVerificationToken: params.bvnVerificationToken,
      email: params.email.trim().toLowerCase(),
      phone: params.phone.trim(),
      password: params.password,
      firstName: params.firstName.trim(),
      lastName: params.lastName.trim(),
      middleName: params.middleName?.trim(),
      dateOfBirth: params.dateOfBirth,
      gender: params.gender,
      deviceId: params.deviceId,
      deviceName: params.deviceName,
      deviceType: params.deviceType,
      ipAddress: params.ipAddress,
    );
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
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
