// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

import '../auth_tokens_model.dart';
import '../user_model.dart';

part 'verify_otp_response.freezed.dart';
part 'verify_otp_response.g.dart';

/// Response model for OTP verification.
@freezed
sealed class VerifyOtpResponse with _$VerifyOtpResponse {
  const factory VerifyOtpResponse({
    required bool success,
    required String message,
    String? passwordSetupToken,
    @Default(false) bool requiresPasswordSetup,
    UserModel? user,
    AuthTokensModel? tokens,
    @Default(false) bool isProfileComplete,
    @Default(<String>[]) List<String> missingProfileItems,
  }) = _VerifyOtpResponse;

  factory VerifyOtpResponse.fromJson(Map<String, dynamic> json) => _$VerifyOtpResponseFromJson(json);
}
