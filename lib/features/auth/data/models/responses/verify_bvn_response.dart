// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'verify_bvn_response.freezed.dart';
part 'verify_bvn_response.g.dart';

/// Customer preview data from BVN verification (for existing customers).
@freezed
sealed class CustomerPreview with _$CustomerPreview {
  const factory CustomerPreview({String? firstName, String? lastName, required String email}) = _CustomerPreview;

  factory CustomerPreview.fromJson(Map<String, dynamic> json) => _$CustomerPreviewFromJson(json);
}

/// Verified BVN data (for new customers).
@freezed
sealed class VerifiedBvnData with _$VerifiedBvnData {
  const factory VerifiedBvnData({
    String? firstName,
    String? lastName,
    String? middleName,
    String? dateOfBirth,
    String? phone,
    String? gender,
  }) = _VerifiedBvnData;

  factory VerifiedBvnData.fromJson(Map<String, dynamic> json) => _$VerifiedBvnDataFromJson(json);
}

/// Response model for BVN verification.
@freezed
sealed class VerifyBvnResponse with _$VerifyBvnResponse {
  const factory VerifyBvnResponse({
    required bool success,
    required bool isExistingCustomer,
    required String message,
    /// For existing customers - preview of customer data
    CustomerPreview? customerPreview,
    /// For new customers - token to use in registration (valid for 30 minutes)
    String? bvnVerificationToken,
    /// For new customers - verified data from BVN
    VerifiedBvnData? verifiedData,
  }) = _VerifyBvnResponse;

  factory VerifyBvnResponse.fromJson(Map<String, dynamic> json) => _$VerifyBvnResponseFromJson(json);
}
