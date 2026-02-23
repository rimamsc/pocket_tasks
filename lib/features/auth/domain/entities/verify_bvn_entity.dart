import 'package:equatable/equatable.dart';

/// Customer preview entity from BVN verification (for existing customers).
class CustomerPreviewEntity extends Equatable {
  const CustomerPreviewEntity({this.firstName, this.lastName, required this.email});

  final String? firstName;
  final String? lastName;
  final String email;

  @override
  List<Object?> get props => <Object?>[firstName, lastName, email];
}

/// Verified BVN data entity (for new customers).
class VerifiedBvnDataEntity extends Equatable {
  const VerifiedBvnDataEntity({
    this.firstName,
    this.lastName,
    this.middleName,
    this.dateOfBirth,
    this.phone,
    this.gender,
  });

  final String? firstName;
  final String? lastName;
  final String? middleName;
  final String? dateOfBirth;
  final String? phone;
  final String? gender;

  @override
  List<Object?> get props => <Object?>[firstName, lastName, middleName, dateOfBirth, phone, gender];
}

/// Verify BVN response entity.
class VerifyBvnEntity extends Equatable {
  const VerifyBvnEntity({
    required this.success,
    required this.isExistingCustomer,
    required this.message,
    this.customerPreview,
    this.bvnVerificationToken,
    this.verifiedData,
  });

  final bool success;
  final bool isExistingCustomer;
  final String message;
  /// For existing customers - preview of customer data
  final CustomerPreviewEntity? customerPreview;
  /// For new customers - token to use in registration (valid for 30 minutes)
  final String? bvnVerificationToken;
  /// For new customers - verified data from BVN
  final VerifiedBvnDataEntity? verifiedData;

  @override
  List<Object?> get props => <Object?>[
        success,
        isExistingCustomer,
        message,
        customerPreview,
        bvnVerificationToken,
        verifiedData,
      ];
}
