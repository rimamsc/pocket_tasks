import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/entities.dart';
import '../repositories/auth_repository.dart';

/// Parameters for registering an existing customer.
class RegisterExistingCustomerParams {
  const RegisterExistingCustomerParams({
    required this.bvn,
    required this.customerId,
    required this.deviceId,
    required this.deviceName,
    required this.deviceType,
    this.ipAddress,
  });

  final String bvn;
  final String customerId;
  final String deviceId;
  final String deviceName;
  final String deviceType;
  final String? ipAddress;
}

/// Use case for registering an existing customer.
class RegisterExistingCustomer {
  const RegisterExistingCustomer(this._repo);

  final AuthRepository _repo;

  Future<Either<Failure, RegistrationEntity>> call(RegisterExistingCustomerParams params) async {
    if (params.bvn.isEmpty) {
      return left(const Failure.generic(message: 'BVN is required'));
    }

    if (params.bvn.length != 11) {
      return left(const Failure.generic(message: 'BVN must be exactly 11 digits'));
    }

    if (params.customerId.isEmpty) {
      return left(const Failure.generic(message: 'Customer ID is required'));
    }

    if (params.deviceId.isEmpty) {
      return left(const Failure.generic(message: 'Device ID is required'));
    }

    return _repo.registerExistingCustomer(
      bvn: params.bvn,
      customerId: params.customerId,
      deviceId: params.deviceId,
      deviceName: params.deviceName,
      deviceType: params.deviceType,
    );
  }
}
