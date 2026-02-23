part of 'verification_cubit.dart';

@freezed
sealed class VerificationState with _$VerificationState {
  /// Initial state with default empty values
  const factory VerificationState.initial({
    @Default('') String code,
    @Default(false) bool showErrorMessages,
  }) = VerificationInitial;

  /// State when code input changes
  const factory VerificationState.inputChanged({
    required String code,
    required bool showErrorMessages,
  }) = VerificationInputChanged;

  /// Loading state during API call
  const factory VerificationState.loading({
    required String code,
    required bool showErrorMessages,
  }) = VerificationLoading;

  /// Result state with either success or failure
  const factory VerificationState.result(
    Either<Failure, Unit> result, {
    required String code,
    required bool showErrorMessages,
  }) = VerificationResult;
}

/// Extension providing helper methods and form validation
extension VerificationStateExtensions on VerificationState {
  /// Transition to loading state while preserving form values
  VerificationState get loading => VerificationState.loading(
        code: code,
        showErrorMessages: showErrorMessages,
      );

  /// Transition to result state with API response
  VerificationState toResult(Either<Failure, Unit> result) =>
      VerificationState.result(
        result,
        code: code,
        showErrorMessages: showErrorMessages,
      );

  /// Form-level validation using InputValidators
  bool get formIsValid => InputValidators.validateOtp(code) == null;

  /// Check if the state is in loading
  bool get isLoading => this is VerificationLoading;

  /// Check if the state has a result
  bool get hasResult => this is VerificationResult;

  /// Get the result if available
  Either<Failure, Unit>? get result => switch (this) {
        VerificationResult(:final Either<Failure, Unit> result) => result,
        _ => null,
      };
}
