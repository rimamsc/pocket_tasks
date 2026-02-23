import 'package:dartz/dartz.dart';

import '../../../../core/common/entities/auth_tokens_entity.dart';
import '../../../../core/errors/failure.dart';
import '../entities/entities.dart';

/// Abstract interface for auth repository.
abstract class AuthRepository {
  /// Verifies BVN.
  Future<Either<Failure, VerifyBvnEntity>> verifyBvn({required String bvn});

  /// Registers an existing customer.
  Future<Either<Failure, RegistrationEntity>> registerExistingCustomer({
    required String bvn,
    required String customerId,
    required String deviceId,
    required String deviceName,
    required String deviceType,
  });

  /// Registers a new customer.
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
  });

  /// Verifies OTP during registration.
  Future<Either<Failure, VerifyOtpEntity>> verifyOtp({required String registrationToken, required String otp});

  /// Sets password for existing customers.
  Future<Either<Failure, VerifyOtpEntity>> setPassword({
    required String passwordSetupToken,
    required String password,
    required String deviceId,
    required String deviceName,
    required String deviceType,
  });

  /// Resends OTP.
  Future<Either<Failure, RegistrationEntity>> resendOtp({required String registrationToken});

  /// Logs in a user with customer ID.
  Future<Either<Failure, LoginEntity>> login({
    required String customerId,
    required String password,
    required String deviceId,
    String? deviceName,
    String? deviceType,
    String? osVersion,
    String? appVersion,
    String? ipAddress,
  });

  /// Verifies 2FA code during login.
  Future<Either<Failure, LoginEntity>> verify2FA({
    required String twoFactorToken,
    required String twoFactorCode,
    String? ipAddress,
  });

  /// Refreshes tokens.
  Future<Either<Failure, AuthTokensEntity>> refreshToken({required String refreshToken});

  /// Logs out a user.
  Future<Either<Failure, Unit>> logout({String? refreshToken});

  /// Changes password.
  Future<Either<Failure, Unit>> changePassword({required String currentPassword, required String newPassword});

  /// Initiates password reset.
  Future<Either<Failure, Unit>> forgotPassword({required String email});

  /// Verifies password reset code.
  Future<Either<Failure, Unit>> verifyResetCode({required String email, required String code});

  /// Resets password with email, code, and new password.
  Future<Either<Failure, Unit>> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  });

  /// Sends email verification.
  Future<Either<Failure, Unit>> sendEmailVerification();

  /// Verifies email with token.
  Future<Either<Failure, Unit>> verifyEmail({required String token});

  /// Sends phone verification.
  Future<Either<Failure, Unit>> sendPhoneVerification();

  /// Verifies phone with code.
  Future<Either<Failure, Unit>> verifyPhone({required String code});
}
