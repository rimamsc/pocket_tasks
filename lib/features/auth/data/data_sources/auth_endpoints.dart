/// Auth API endpoints.
class AuthEndpoints {
  AuthEndpoints._();

  static const String verifyOtp = 'auth/register/verify-otp';
  static const String setPassword = 'auth/register/set-password';
  static const String resendOtp = 'auth/register/resend-otp';
  static const String profileCompletion = 'auth/profile-completion';
  static const String signup = 'auth/signup';
  static const String login = 'auth/login';
  static const String verify2FA = 'auth/verify-2fa';
  static const String refresh = 'auth/refresh';
  static const String logout = 'auth/logout';
  static const String changePassword = 'auth/change-password';
  static const String forgotPassword = 'auth/forgot-password';
  static const String verifyResetCode = 'auth/verify-reset-code';
  static const String resetPassword = 'auth/reset-password';
  static const String sendEmailVerification = 'auth/send-email-verification';
  static const String verifyEmail = 'auth/verify-email';
}
