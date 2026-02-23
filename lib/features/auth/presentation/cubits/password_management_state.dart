part of 'password_management_cubit.dart';

@freezed
sealed class PasswordManagementState with _$PasswordManagementState {
  /// Initial state with default empty values
  const factory PasswordManagementState.initial({
    @Default('') String email,
    @Default('') String resetCode,
    @Default('') String currentPassword,
    @Default('') String newPassword,
    @Default('') String confirmPassword,
    @Default(false) bool showErrorMessages,
  }) = PasswordManagementInitial;

  /// State when input fields change
  const factory PasswordManagementState.inputChanged({
    required String email,
    required String resetCode,
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
    required bool showErrorMessages,
  }) = PasswordManagementInputChanged;

  /// Loading state during API call
  const factory PasswordManagementState.loading({
    required String email,
    required String resetCode,
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
    required bool showErrorMessages,
  }) = PasswordManagementLoading;

  /// Result state with either success or failure
  const factory PasswordManagementState.result(
    Either<Failure, Unit> result, {
    required String email,
    required String resetCode,
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
    required bool showErrorMessages,
  }) = PasswordManagementResult;
}

/// Extension providing helper methods and form validation
extension PasswordManagementStateExtensions on PasswordManagementState {
  /// Transition to loading state while preserving form values
  PasswordManagementState get loading => PasswordManagementState.loading(
        email: email,
        resetCode: resetCode,
        currentPassword: currentPassword,
        newPassword: newPassword,
        confirmPassword: confirmPassword,
        showErrorMessages: showErrorMessages,
      );

  /// Transition to result state with API response
  PasswordManagementState toResult(Either<Failure, Unit> result) =>
      PasswordManagementState.result(
        result,
        email: email,
        resetCode: resetCode,
        currentPassword: currentPassword,
        newPassword: newPassword,
        confirmPassword: confirmPassword,
        showErrorMessages: showErrorMessages,
      );

  /// Forgot password form validation (just email)
  bool get forgotPasswordFormIsValid =>
      InputValidators.validateEmailAddress(email) == null;

  /// Verify reset code form validation (email + 6-digit code)
  bool get verifyResetCodeFormIsValid =>
      email.isNotEmpty && resetCode.length == 6 && RegExp(r'^\d{6}$').hasMatch(resetCode);

  /// Reset password form validation (new password + confirm)
  bool get resetPasswordFormIsValid =>
      InputValidators.validatePassword(newPassword) == null &&
      InputValidators.validatePasswordMatch(newPassword, confirmPassword) == null;

  /// Change password form validation (current + new + confirm)
  bool get changePasswordFormIsValid =>
      InputValidators.validateLoginPassword(currentPassword) == null &&
      InputValidators.validatePassword(newPassword) == null &&
      InputValidators.validatePasswordMatch(newPassword, confirmPassword) == null;

  /// Check if the state is in loading
  bool get isLoading => this is PasswordManagementLoading;

  /// Check if the state has a result
  bool get hasResult => this is PasswordManagementResult;

  /// Get the result if available
  Either<Failure, Unit>? get result => switch (this) {
        PasswordManagementResult(:final Either<Failure, Unit> result) => result,
        _ => null,
      };
}
