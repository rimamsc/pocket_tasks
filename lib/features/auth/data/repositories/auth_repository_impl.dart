import 'package:dartz/dartz.dart';

import '../../../../core/common/entities/auth_tokens_entity.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/utils/repository.dart';
import '../../domain/entities/entities.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_sources/auth_remote_data_source.dart';
import '../mappers/auth_mapper.dart';
import '../models/models.dart';

/// Implementation of auth repository.
class AuthRepositoryImpl extends Repository implements AuthRepository {
  AuthRepositoryImpl({required AuthRemoteDataSource api}) : _api = api;

  final AuthRemoteDataSource _api;

  @override
  Future<Either<Failure, VerifyBvnEntity>> verifyBvn({required String bvn}) {
    final Future<Either<Failure, VerifyBvnEntity>> value = makeRequest(() async {
      final VerifyBvnResponse response = await _api.verifyBvn(VerifyBvnRequest(bvn: bvn));
      return AuthMapper.mapVerifyBvnResponse(response);
    });
    return value;
  }

  @override
  Future<Either<Failure, RegistrationEntity>> registerExistingCustomer({
    required String bvn,
    required String customerId,
    required String deviceId,
    required String deviceName,
    required String deviceType,
  }) => makeRequest(() async {
    final RegistrationResponse response = await _api.registerExistingCustomer(
      ExistingCustomerRegisterRequest(
        bvn: bvn,
        customerId: customerId,
        deviceId: deviceId,
        deviceName: deviceName,
        deviceType: deviceType,
      ),
    );
    return AuthMapper.mapRegistrationResponse(response);
  });

  @override
  Future<Either<Failure, RegistrationEntity>> registerNewCustomer({
    required String bvn,
    String? bvnVerificationToken,
    required String email,
    required String phone,
    required String password,
    required String firstName,
    required String lastName,
    String? middleName,
    required String dateOfBirth,
    required String gender,
    required String deviceId,
    required String deviceName,
    required String deviceType,
    String? ipAddress,
  }) => makeRequest(() async {
    final RegistrationResponse response = await _api.registerNewCustomer(
      NewCustomerRegisterRequest(
        bvn: bvn,
        bvnVerificationToken: bvnVerificationToken,
        email: email,
        phone: phone,
        password: password,
        firstName: firstName,
        lastName: lastName,
        middleName: middleName,
        dateOfBirth: dateOfBirth,
        gender: gender,
        deviceId: deviceId,
        deviceName: deviceName,
        deviceType: deviceType,
        ipAddress: ipAddress,
      ),
    );
    return AuthMapper.mapRegistrationResponse(response);
  });

  @override
  Future<Either<Failure, VerifyOtpEntity>> verifyOtp({required String registrationToken, required String otp}) =>
      makeRequest(() async {
        final VerifyOtpResponse response = await _api.verifyOtp(
          VerifyOtpRequest(registrationToken: registrationToken, otp: otp),
        );
        return AuthMapper.mapVerifyOtpResponse(response);
      });

  @override
  Future<Either<Failure, VerifyOtpEntity>> setPassword({
    required String passwordSetupToken,
    required String password,
    required String deviceId,
    required String deviceName,
    required String deviceType,
  }) => makeRequest(() async {
    final VerifyOtpResponse response = await _api.setPassword(
      SetPasswordRequest(
        passwordSetupToken: passwordSetupToken,
        password: password,
        deviceId: deviceId,
        deviceName: deviceName,
        deviceType: deviceType,
      ),
    );
    return AuthMapper.mapVerifyOtpResponse(response);
  });

  @override
  Future<Either<Failure, RegistrationEntity>> resendOtp({required String registrationToken}) => makeRequest(() async {
    final RegistrationResponse response = await _api.resendOtp(ResendOtpRequest(registrationToken: registrationToken));
    return AuthMapper.mapRegistrationResponse(response);
  });

  @override
  Future<Either<Failure, LoginEntity>> login({
    required String customerId,
    required String password,
    required String deviceId,
    String? deviceName,
    String? deviceType,
    String? osVersion,
    String? appVersion,
    String? ipAddress,
  }) => makeRequest(() async {
    final LoginResponse response = await _api.login(
      LoginRequest(
        customerId: customerId,
        password: password,
        deviceId: deviceId,
        deviceName: deviceName,
        deviceType: deviceType,
        osVersion: osVersion,
        appVersion: appVersion,
        ipAddress: ipAddress,
      ),
    );
    return AuthMapper.mapLoginResponse(response);
  });

  @override
  Future<Either<Failure, LoginEntity>> verify2FA({
    required String twoFactorToken,
    required String twoFactorCode,
    String? ipAddress,
  }) => makeRequest(() async {
    final Verify2FAResponse response = await _api.verify2FA(
      Verify2FARequest(twoFactorToken: twoFactorToken, twoFactorCode: twoFactorCode, ipAddress: ipAddress),
    );
    return AuthMapper.mapVerify2FAResponse(response);
  });

  @override
  Future<Either<Failure, AuthTokensEntity>> refreshToken({required String refreshToken}) => makeRequest(() async {
    final AuthTokensModel response = await _api.refreshToken(RefreshTokenRequest(refreshToken: refreshToken));
    return AuthMapper.mapAuthTokensModel(response);
  });

  @override
  Future<Either<Failure, Unit>> logout({String? refreshToken}) async {
    final Either<Failure, void> result = await makeRequest(() => _api.logout(refreshToken: refreshToken));
    return result.map((_) => unit);
  }

  @override
  Future<Either<Failure, Unit>> changePassword({required String currentPassword, required String newPassword}) async {
    final Either<Failure, void> result = await makeRequest(
      () => _api.changePassword(ChangePasswordRequest(currentPassword: currentPassword, newPassword: newPassword)),
    );
    return result.map((_) => unit);
  }

  @override
  Future<Either<Failure, Unit>> forgotPassword({required String email}) async {
    final Either<Failure, void> result = await makeRequest(
      () => _api.forgotPassword(ForgotPasswordRequest(email: email)),
    );
    return result.map((_) => unit);
  }

  @override
  Future<Either<Failure, Unit>> verifyResetCode({required String email, required String code}) async {
    final Either<Failure, void> result = await makeRequest(
      () => _api.verifyResetCode(VerifyResetCodeRequest(email: email, code: code)),
    );
    return result.map((_) => unit);
  }

  @override
  Future<Either<Failure, Unit>> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    final Either<Failure, void> result = await makeRequest(
      () => _api.resetPassword(ResetPasswordRequest(email: email, code: code, newPassword: newPassword)),
    );
    return result.map((_) => unit);
  }

  @override
  Future<Either<Failure, Unit>> sendEmailVerification() async {
    final Either<Failure, void> result = await makeRequest(_api.sendEmailVerification);
    return result.map((_) => unit);
  }

  @override
  Future<Either<Failure, Unit>> verifyEmail({required String token}) async {
    final Either<Failure, void> result = await makeRequest(() => _api.verifyEmail(token));
    return result.map((_) => unit);
  }

  @override
  Future<Either<Failure, Unit>> sendPhoneVerification() async {
    final Either<Failure, void> result = await makeRequest(_api.sendPhoneVerification);
    return result.map((_) => unit);
  }

  @override
  Future<Either<Failure, Unit>> verifyPhone({required String code}) async {
    final Either<Failure, void> result = await makeRequest(() => _api.verifyPhone(code));
    return result.map((_) => unit);
  }
}
