// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'new_customer_register_request.freezed.dart';
part 'new_customer_register_request.g.dart';

/// Request model for new customer registration.
@freezed
sealed class NewCustomerRegisterRequest with _$NewCustomerRegisterRequest {
  const factory NewCustomerRegisterRequest({
    required String bvn,
    /// Token from BVN verification (valid for 30 minutes)
    String? bvnVerificationToken,
    required String email,
    required String phone,
    required String password,
    required String firstName,
    required String lastName,
    String? middleName,
    required String dateOfBirth,
    required String gender,
    required String deviceId,
    required String deviceName,
    required String deviceType,
    String? ipAddress,
  }) = _NewCustomerRegisterRequest;

  factory NewCustomerRegisterRequest.fromJson(Map<String, dynamic> json) =>
      _$NewCustomerRegisterRequestFromJson(json);
}
