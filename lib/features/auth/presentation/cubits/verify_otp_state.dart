part of 'verify_otp_cubit.dart';

@freezed
sealed class VerifyOtpState with _$VerifyOtpState {
  /// Initial state with default empty values
  const factory VerifyOtpState.initial({
    @Default('') String otp,
    @Default(false) bool showErrorMessages,
    @Default(0) int remainingTime,
    @Default(false) bool isResending,
  }) = VerifyOtpInitial;

  /// State when OTP input changes
  const factory VerifyOtpState.inputChanged({
    required String otp,
    required bool showErrorMessages,
    @Default(0) int remainingTime,
    @Default(false) bool isResending,
  }) = VerifyOtpInputChanged;

  /// Loading state during API call
  const factory VerifyOtpState.loading({
    required String otp,
    required bool showErrorMessages,
    @Default(0) int remainingTime,
    @Default(false) bool isResending,
  }) = VerifyOtpLoading;

  /// Result state with either success or failure
  const factory VerifyOtpState.result(
    Either<Failure, VerifyOtpEntity> result, {
    required String otp,
    required bool showErrorMessages,
    @Default(0) int remainingTime,
    @Default(false) bool isResending,
  }) = VerifyOtpResult;
}

/// Extension providing helper methods and form validation
extension VerifyOtpStateExtensions on VerifyOtpState {
  /// Transition to loading state while preserving form values
  VerifyOtpState get loading => VerifyOtpState.loading(
        otp: otp,
        showErrorMessages: showErrorMessages,
        remainingTime: remainingTime,
        isResending: isResending,
      );

  /// Transition to result state with API response
  VerifyOtpState toResult(Either<Failure, VerifyOtpEntity> result) =>
      VerifyOtpState.result(
        result,
        otp: otp,
        showErrorMessages: showErrorMessages,
        remainingTime: remainingTime,
        isResending: isResending,
      );

  /// Form-level validation using InputValidators
  bool get formIsValid => InputValidators.validateOtp(otp) == null;

  /// Check if the state is in loading
  bool get isLoading => this is VerifyOtpLoading;

  /// Check if the state has a result
  bool get hasResult => this is VerifyOtpResult;

  /// Check if countdown is active
  bool get isCountdownActive => remainingTime > 0;

  /// Check if resend button should be shown
  bool get showResendButton => !isCountdownActive && !isResending;

  /// Get the result if available
  Either<Failure, VerifyOtpEntity>? get result => switch (this) {
        VerifyOtpResult(:final Either<Failure, VerifyOtpEntity> result) =>
          result,
        _ => null,
      };
}
