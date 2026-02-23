import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/entities.dart';
import '../repositories/auth_repository.dart';

/// Use case for verifying BVN.
class VerifyBvn {
  const VerifyBvn(this._repo);

  final AuthRepository _repo;

  Future<Either<Failure, VerifyBvnEntity>> call({required String bvn}) async {
    if (bvn.isEmpty) {
      return left(const Failure.generic(message: 'BVN is required'));
    }

    if (bvn.length != 11) {
      return left(const Failure.generic(message: 'BVN must be exactly 11 digits'));
    }

    if (!_isValidBvn(bvn)) {
      return left(const Failure.generic(message: 'BVN must contain only digits'));
    }

    return _repo.verifyBvn(bvn: bvn);
  }

  bool _isValidBvn(String bvn) {
    return RegExp(r'^\d{11}$').hasMatch(bvn);
  }
}
