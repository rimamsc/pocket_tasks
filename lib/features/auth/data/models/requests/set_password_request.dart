// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'set_password_request.freezed.dart';
part 'set_password_request.g.dart';

/// Request model for setting password (existing customers).
@freezed
sealed class SetPasswordRequest with _$SetPasswordRequest {
  const factory SetPasswordRequest({
    required String passwordSetupToken,
    required String password,
    required String deviceId,
    required String deviceName,
    required String deviceType,
  }) = _SetPasswordRequest;

  factory SetPasswordRequest.fromJson(Map<String, dynamic> json) =>
      _$SetPasswordRequestFromJson(json);
}
