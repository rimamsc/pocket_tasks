// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'verify_2fa_request.freezed.dart';
part 'verify_2fa_request.g.dart';

/// Request model for 2FA verification during login.
@freezed
sealed class Verify2FARequest with _$Verify2FARequest {
  const factory Verify2FARequest({
    /// Temporary token received from login when 2FA is required.
    required String twoFactorToken,
    /// 6-8 character code from authenticator app or backup code.
    required String twoFactorCode,
    /// IP address of the user.
    String? ipAddress,
  }) = _Verify2FARequest;

  factory Verify2FARequest.fromJson(Map<String, dynamic> json) =>
      _$Verify2FARequestFromJson(json);
}
