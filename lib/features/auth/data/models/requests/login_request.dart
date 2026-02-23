// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_request.freezed.dart';
part 'login_request.g.dart';

/// Request model for user login.
/// Login with customer ID only.
@freezed
sealed class LoginRequest with _$LoginRequest {
  const factory LoginRequest({
    /// User's customer ID
    required String customerId,
    required String password,
    required String deviceId,
    String? deviceName,
    String? deviceType,
    String? osVersion,
    String? appVersion,
    String? ipAddress,
  }) = _LoginRequest;

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);
}
