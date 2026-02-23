import '../../../../core/common/entities/auth_tokens_entity.dart';
import '../../../../core/common/entities/user_entity.dart';
import '../../domain/entities/entities.dart';
import '../models/models.dart';

/// Mapper class for Auth feature.
class AuthMapper {
  AuthMapper._();

  /// Maps VerifyBvnResponse to VerifyBvnEntity.
  static VerifyBvnEntity mapVerifyBvnResponse(VerifyBvnResponse response) {
    return VerifyBvnEntity(
      success: response.success,
      isExistingCustomer: response.isExistingCustomer,
      message: response.message,
      customerPreview: response.customerPreview != null
          ? CustomerPreviewEntity(
              firstName: response.customerPreview!.firstName,
              lastName: response.customerPreview!.lastName,
              email: response.customerPreview!.email,
            )
          : null,
      bvnVerificationToken: response.bvnVerificationToken,
      verifiedData: response.verifiedData != null
          ? VerifiedBvnDataEntity(
              firstName: response.verifiedData!.firstName,
              lastName: response.verifiedData!.lastName,
              middleName: response.verifiedData!.middleName,
              dateOfBirth: response.verifiedData!.dateOfBirth,
              phone: response.verifiedData!.phone,
              gender: response.verifiedData!.gender,
            )
          : null,
    );
  }

  /// Maps RegistrationResponse to RegistrationEntity.
  static RegistrationEntity mapRegistrationResponse(RegistrationResponse response) {
    return RegistrationEntity(
      success: response.success,
      message: response.message,
      emailMasked: response.emailMasked,
      registrationToken: response.registrationToken,
    );
  }

  /// Maps VerifyOtpResponse to VerifyOtpEntity.
  static VerifyOtpEntity mapVerifyOtpResponse(VerifyOtpResponse response) {
    return VerifyOtpEntity(
      success: response.success,
      message: response.message,
      passwordSetupToken: response.passwordSetupToken,
      requiresPasswordSetup: response.requiresPasswordSetup,
      user: response.user != null ? mapUserModel(response.user!) : null,
      tokens: response.tokens != null ? mapAuthTokensModel(response.tokens!) : null,
      isProfileComplete: response.isProfileComplete,
      missingProfileItems: response.missingProfileItems,
    );
  }

  /// Maps LoginResponse to LoginEntity.
  /// Handles both successful login and 2FA required cases.
  static LoginEntity mapLoginResponse(LoginResponse response) {
    // If 2FA is required, return entity with 2FA flag
    if (response.requires2FA) {
      return LoginEntity(
        requires2FA: true,
        twoFactorToken: response.twoFactorToken,
        message: response.message,
      );
    }

    // Regular successful login
    return LoginEntity(
      user: response.user != null ? mapUserModel(response.user!) : null,
      tokens: response.tokens != null ? mapAuthTokensModel(response.tokens!) : null,
      message: response.message,
    );
  }

  /// Maps Verify2FAResponse to LoginEntity.
  static LoginEntity mapVerify2FAResponse(Verify2FAResponse response) {
    return LoginEntity(
      user: mapUserModel(response.user),
      tokens: mapAuthTokensModel(response.tokens),
      message: response.message,
    );
  }

  /// Maps UserModel to UserEntity.
  static UserEntity mapUserModel(UserModel model) {
    return UserEntity(
      id: model.id,
      email: model.email,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  /// Maps AuthTokensModel to AuthTokensEntity.
  static AuthTokensEntity mapAuthTokensModel(AuthTokensModel model) {
    return AuthTokensEntity(
      accessToken: model.accessToken,
      refreshToken: model.refreshToken,
      expiresIn: model.expiresIn,
    );
  }
}
