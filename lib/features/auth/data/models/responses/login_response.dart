// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

import '../auth_tokens_model.dart';
import '../user_model.dart';

part 'login_response.freezed.dart';
part 'login_response.g.dart';

/// Response model for login.
/// Handles both successful login and 2FA required cases.
@freezed
sealed class LoginResponse with _$LoginResponse {
  const factory LoginResponse({
    /// User data (null if 2FA is required).
    UserModel? user,
    /// Auth tokens (null if 2FA is required).
    AuthTokensModel? tokens,
    /// Response message.
    String? message,
    /// Whether 2FA verification is required.
    @Default(false) bool requires2FA,
    /// Temporary token for 2FA verification (only present when requires2FA is true).
    String? twoFactorToken,
  }) = _LoginResponse;

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);
}

/// Response model for 2FA verification during login.
@freezed
sealed class Verify2FAResponse with _$Verify2FAResponse {
  const factory Verify2FAResponse({
    required UserModel user,
    required AuthTokensModel tokens,
    String? message,
  }) = _Verify2FAResponse;

  factory Verify2FAResponse.fromJson(Map<String, dynamic> json) =>
      _$Verify2FAResponseFromJson(json);
}
