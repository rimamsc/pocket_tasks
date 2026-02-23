import '../models/models.dart';

/// Abstract interface for auth remote data source.
abstract class AuthRemoteDataSource {
 
  /// Verifies OTP during registration.
  Future<VerifyOtpResponse> verifyOtp(VerifyOtpRequest request);

  /// Sets password for existing customers.
  Future<VerifyOtpResponse> setPassword(SetPasswordRequest request);

  /// Resends OTP.
  Future<RegistrationResponse> resendOtp(ResendOtpRequest request);

  /// Gets profile completion status.
  Future<Map<String, dynamic>> getProfileCompletion();

  /// Logs in a user.
  Future<LoginResponse> login(LoginRequest request);

  /// Verifies 2FA code during login.
  Future<Verify2FAResponse> verify2FA(Verify2FARequest request);

  /// Refreshes tokens.
  Future<AuthTokensModel> refreshToken(RefreshTokenRequest request);

  /// Logs out a user.
  Future<void> logout({String? refreshToken});

  /// Changes password.
  Future<void> changePassword(ChangePasswordRequest request);

  /// Initiates password reset.
  Future<void> forgotPassword(ForgotPasswordRequest request);

  /// Verifies password reset code.
  Future<void> verifyResetCode(VerifyResetCodeRequest request);

  /// Resets password with email, code, and new password.
  Future<void> resetPassword(ResetPasswordRequest request);

  /// Sends email verification.
  Future<void> sendEmailVerification();

  /// Verifies email with token.
  Future<void> verifyEmail(String token);

}
