// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'resend_otp_request.freezed.dart';
part 'resend_otp_request.g.dart';

/// Request model for resending OTP.
@freezed
sealed class ResendOtpRequest with _$ResendOtpRequest {
  const factory ResendOtpRequest({
    required String registrationToken,
  }) = _ResendOtpRequest;

  factory ResendOtpRequest.fromJson(Map<String, dynamic> json) =>
      _$ResendOtpRequestFromJson(json);
}
