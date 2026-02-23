part of 'set_password_cubit.dart';

@freezed
sealed class SetPasswordState with _$SetPasswordState {
  /// Initial state with default empty values
  const factory SetPasswordState.initial({
    @Default('') String password,
    @Default('') String confirmPassword,
    @Default(false) bool showErrorMessages,
  }) = SetPasswordInitial;

  /// State when input fields change
  const factory SetPasswordState.inputChanged({
    required String password,
    required String confirmPassword,
    required bool showErrorMessages,
  }) = SetPasswordInputChanged;

  /// Loading state during API call
  const factory SetPasswordState.loading({
    required String password,
    required String confirmPassword,
    required bool showErrorMessages,
  }) = SetPasswordLoading;

  /// Result state with either success or failure
  const factory SetPasswordState.result(
    Either<Failure, VerifyOtpEntity> result, {
    required String password,
    required String confirmPassword,
    required bool showErrorMessages,
  }) = SetPasswordResult;
}

/// Extension providing helper methods and form validation
extension SetPasswordStateExtensions on SetPasswordState {
  /// Transition to loading state while preserving form values
  SetPasswordState get loading => SetPasswordState.loading(
        password: password,
        confirmPassword: confirmPassword,
        showErrorMessages: showErrorMessages,
      );

  /// Transition to result state with API response
  SetPasswordState toResult(Either<Failure, VerifyOtpEntity> result) =>
      SetPasswordState.result(
        result,
        password: password,
        confirmPassword: confirmPassword,
        showErrorMessages: showErrorMessages,
      );

  /// Form-level validation using InputValidators
  bool get formIsValid =>
      InputValidators.validatePassword(password) == null &&
      InputValidators.validatePasswordMatch(password, confirmPassword) == null;

  /// Check if the state is in loading
  bool get isLoading => this is SetPasswordLoading;

  /// Check if the state has a result
  bool get hasResult => this is SetPasswordResult;

  /// Get the result if available
  Either<Failure, VerifyOtpEntity>? get result => switch (this) {
        SetPasswordResult(:final Either<Failure, VerifyOtpEntity> result) =>
          result,
        _ => null,
      };
}
