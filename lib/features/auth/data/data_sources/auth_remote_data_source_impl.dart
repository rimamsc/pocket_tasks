import '../../../../core/utils/http_client.dart';
import '../models/models.dart';
import 'auth_endpoints.dart';
import 'auth_remote_data_source.dart';

/// Implementation of auth remote data source.
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl({required AppHTTPClient client}) : _client = client;

  final AppHTTPClient _client;

  /// Extracts data from API response wrapper.
  /// API returns: {success: bool, data: {...}, ...}
  Map<String, dynamic> _extractData(Map<String, dynamic> json) {
    if (json['data'] is Map<String, dynamic>) {
      return json['data'] as Map<String, dynamic>;
    }
    return json;
  }

  @override
  Future<VerifyBvnResponse> verifyBvn(VerifyBvnRequest request) async {
    final Map<String, dynamic> json = await _client.post(AuthEndpoints.verifyBvn, body: request.toJson());
    return VerifyBvnResponse.fromJson(_extractData(json));
  }

  @override
  Future<RegistrationResponse> registerExistingCustomer(ExistingCustomerRegisterRequest request) async {
    final Map<String, dynamic> json = await _client.post(
      AuthEndpoints.registerExistingCustomer,
      body: request.toJson(),
    );
    return RegistrationResponse.fromJson(_extractData(json));
  }

  @override
  Future<RegistrationResponse> registerNewCustomer(NewCustomerRegisterRequest request) async {
    final Map<String, dynamic> json = await _client.post(AuthEndpoints.registerNewCustomer, body: request.toJson());
    return RegistrationResponse.fromJson(_extractData(json));
  }

  @override
  Future<VerifyOtpResponse> verifyOtp(VerifyOtpRequest request) async {
    final Map<String, dynamic> json = await _client.post(AuthEndpoints.verifyOtp, body: request.toJson());
    return VerifyOtpResponse.fromJson(_extractData(json));
  }

  @override
  Future<VerifyOtpResponse> setPassword(SetPasswordRequest request) async {
    final Map<String, dynamic> json = await _client.post(AuthEndpoints.setPassword, body: request.toJson());
    return VerifyOtpResponse.fromJson(_extractData(json));
  }

  @override
  Future<RegistrationResponse> resendOtp(ResendOtpRequest request) async {
    final Map<String, dynamic> json = await _client.post(AuthEndpoints.resendOtp, body: request.toJson());
    return RegistrationResponse.fromJson(_extractData(json));
  }

  @override
  Future<Map<String, dynamic>> getProfileCompletion() async {
    final Map<String, dynamic> json = await _client.get(AuthEndpoints.profileCompletion);
    return _extractData(json);
  }

  @override
  Future<LoginResponse> login(LoginRequest request) async {
    final Map<String, dynamic> json = await _client.post(AuthEndpoints.login, body: request.toJson());
    return LoginResponse.fromJson(_extractData(json));
  }

  @override
  Future<Verify2FAResponse> verify2FA(Verify2FARequest request) async {
    final Map<String, dynamic> json = await _client.post(
      AuthEndpoints.verify2FA,
      body: request.toJson(),
    );
    return Verify2FAResponse.fromJson(_extractData(json));
  }

  @override
  Future<AuthTokensModel> refreshToken(RefreshTokenRequest request) async {
    final Map<String, dynamic> json = await _client.post(AuthEndpoints.refresh, body: request.toJson());
    // Tokens might be in data.tokens or directly in tokens
    final Map<String, dynamic> data = _extractData(json);
    final Map<String, dynamic> tokens = data['tokens'] as Map<String, dynamic>? ?? data;
    return AuthTokensModel.fromJson(tokens);
  }

  @override
  Future<void> logout({String? refreshToken}) async {
    await _client.post(
      AuthEndpoints.logout,
      body: refreshToken != null ? <String, dynamic>{'refreshToken': refreshToken} : <String, dynamic>{},
    );
  }

  @override
  Future<void> changePassword(ChangePasswordRequest request) async {
    await _client.post(AuthEndpoints.changePassword, body: request.toJson());
  }

  @override
  Future<void> forgotPassword(ForgotPasswordRequest request) async {
    await _client.post(AuthEndpoints.forgotPassword, body: request.toJson());
  }

  @override
  Future<void> verifyResetCode(VerifyResetCodeRequest request) async {
    await _client.post(AuthEndpoints.verifyResetCode, body: request.toJson());
  }

  @override
  Future<void> resetPassword(ResetPasswordRequest request) async {
    await _client.post(AuthEndpoints.resetPassword, body: request.toJson());
  }

  @override
  Future<void> sendEmailVerification() async {
    await _client.post(AuthEndpoints.sendEmailVerification, body: <String, dynamic>{});
  }

  @override
  Future<void> verifyEmail(String token) async {
    await _client.get(AuthEndpoints.verifyEmail, queryParameters: <String, dynamic>{'token': token});
  }

  @override
  Future<void> sendPhoneVerification() async {
    await _client.post(AuthEndpoints.sendPhoneVerification, body: <String, dynamic>{});
  }

  @override
  Future<void> verifyPhone(String code) async {
    await _client.post(AuthEndpoints.verifyPhone, body: <String, dynamic>{'code': code});
  }

  @override
  Future<Map<String, dynamic>> getVerificationStatus() async {
    final Map<String, dynamic> json = await _client.get(AuthEndpoints.verificationStatus);
    return _extractData(json);
  }
}
