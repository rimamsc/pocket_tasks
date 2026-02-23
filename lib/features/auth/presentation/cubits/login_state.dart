part of 'login_cubit.dart';

@freezed
sealed class LoginState with _$LoginState {
  /// Initial state with default empty values
  const factory LoginState.initial({
    @Default('') String customerId,
    @Default('') String password,
    @Default(false) bool showErrorMessages,
  }) = LoginInitial;

  /// State when input fields change
  /// if you are saying this is required and not passing a value. these are all different kind of state that the data is in. like different phases a data will go through but a state is the data
  const factory LoginState.inputChanged({
    required String customerId,
    required String password,
    required bool showErrorMessages,
  }) = LoginInputChanged;

  /// Loading state during API call. we parse a value at the point of loading whatever value we can parse in the same value
  const factory LoginState.loading({
    required String customerId,
    required String password,
    required bool showErrorMessages,
  }) = LoginLoading;

  /// 2FA required state - user needs to enter 2FA code
  const factory LoginState.requires2FA({
    required String customerId,
    required String password,
    required String twoFactorToken,
    @Default('') String twoFactorCode,
    @Default(false) bool showErrorMessages,
  }) = LoginRequires2FA;

  /// Verifying 2FA code
  const factory LoginState.verifying2FA({
    required String customerId,
    required String password,
    required String twoFactorToken,
    required String twoFactorCode,
    required bool showErrorMessages,
  }) = LoginVerifying2FA;

  /// Result state with either success or failure
  const factory LoginState.result(
    Either<Failure, LoginEntity> result, {
    required String customerId,
    required String password,
    required bool showErrorMessages,
  }) = LoginResult;
}

/// Extension providing helper methods and form validation
extension LoginStateExtensions on LoginState {
  /// Transition to loading state while preserving form values
  LoginState get loading => LoginState.loading(
        customerId: customerId,
        password: password,
        showErrorMessages: showErrorMessages,
      );

  /// Transition to 2FA required state
  LoginState toRequires2FA(String twoFactorToken) => LoginState.requires2FA(
        customerId: customerId,
        password: password,
        twoFactorToken: twoFactorToken,
      );

  /// Transition to verifying 2FA state
  LoginState get verifying2FA {
    if (this is LoginRequires2FA) {
      final LoginRequires2FA current = this as LoginRequires2FA;
      return LoginState.verifying2FA(
        customerId: current.customerId,
        password: current.password,
        twoFactorToken: current.twoFactorToken,
        twoFactorCode: current.twoFactorCode,
        showErrorMessages: current.showErrorMessages,
      );
    }
    throw StateError('Cannot transition to verifying2FA from current state');
  }

  /// Transition to result state with API response
  LoginState toResult(Either<Failure, LoginEntity> result) => LoginState.result(
        result,
        customerId: customerId,
        password: password,
        showErrorMessages: showErrorMessages,
      );

  /// Form-level validation using InputValidators
  /// Returns true only when all required fields are valid
  bool get formIsValid =>
      InputValidators.validateCustomerId(customerId) == null &&
      InputValidators.validateLoginPassword(password) == null;

  /// Check if the state is in loading
  bool get isLoading => this is LoginLoading || this is LoginVerifying2FA;

  /// Check if the state requires 2FA
  bool get requires2FA => this is LoginRequires2FA;

  /// Check if 2FA code is valid (6-8 characters)
  bool get is2FACodeValid {
    if (this is LoginRequires2FA) {
      final String code = (this as LoginRequires2FA).twoFactorCode;
      return code.length >= 6 && code.length <= 8;
    }
    return false;
  }

  /// Check if the state has a result
  bool get hasResult => this is LoginResult;

  /// Get the result if available
  Either<Failure, LoginEntity>? get result => switch (this) {
        LoginResult(:final Either<Failure, LoginEntity> result) => result,
        _ => null,
      };

  /// Get the 2FA token if in 2FA state
  String? get twoFactorToken => switch (this) {
        LoginRequires2FA(:final String twoFactorToken) => twoFactorToken,
        LoginVerifying2FA(:final String twoFactorToken) => twoFactorToken,
        _ => null,
      };
}
