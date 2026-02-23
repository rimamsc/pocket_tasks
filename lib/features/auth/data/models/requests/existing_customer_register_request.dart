// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'existing_customer_register_request.freezed.dart';
part 'existing_customer_register_request.g.dart';

/// Request model for existing customer registration.
@freezed
sealed class ExistingCustomerRegisterRequest with _$ExistingCustomerRegisterRequest {
  const factory ExistingCustomerRegisterRequest({
    required String bvn,
    required String customerId,
    required String deviceId,
    required String deviceName,
    required String deviceType,
  }) = _ExistingCustomerRegisterRequest;

  factory ExistingCustomerRegisterRequest.fromJson(Map<String, dynamic> json) =>
      _$ExistingCustomerRegisterRequestFromJson(json);
}
