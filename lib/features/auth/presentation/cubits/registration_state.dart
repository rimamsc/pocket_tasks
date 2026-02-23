part of 'registration_cubit.dart';

@freezed
sealed class RegistrationState with _$RegistrationState {
  /// Initial state with default empty values
  const factory RegistrationState.initial({
    @Default('') String firstName,
    @Default('') String middleName,
    @Default('') String lastName,
    @Default('') String email,
    @Default('') String password,
    @Default('') String confirmPassword,
    @Default('') String phone,
    @Default('') String bvn,
    @Default('') String dateOfBirth,
    @Default('') String gender,
    @Default(false) bool agreedToTerms,
    @Default(false) bool showErrorMessages,
  }) = RegistrationInitial;

  /// State when input fields change
  const factory RegistrationState.inputChanged({
    required String firstName,
    required String middleName,
    required String lastName,
    required String email,
    required String password,
    required String confirmPassword,
    required String phone,
    required String bvn,
    required String dateOfBirth,
    required String gender,
    required bool agreedToTerms,
    required bool showErrorMessages,
  }) = RegistrationInputChanged;

  /// Loading state during API call
  const factory RegistrationState.loading({
    required String firstName,
    required String middleName,
    required String lastName,
    required String email,
    required String password,
    required String confirmPassword,
    required String phone,
    required String bvn,
    required String dateOfBirth,
    required String gender,
    required bool agreedToTerms,
    required bool showErrorMessages,
  }) = RegistrationLoading;

  /// Result state with either success or failure
  const factory RegistrationState.result(
    Either<Failure, RegistrationEntity> result, {
    required String firstName,
    required String middleName,
    required String lastName,
    required String email,
    required String password,
    required String confirmPassword,
    required String phone,
    required String bvn,
    required String dateOfBirth,
    required String gender,
    required bool agreedToTerms,
    required bool showErrorMessages,
  }) = RegistrationResult;
}

/// Extension providing helper methods and form validation
extension RegistrationStateExtensions on RegistrationState {
  /// Transition to loading state while preserving form values
  RegistrationState get loading => RegistrationState.loading(
        firstName: firstName,
        middleName: middleName,
        lastName: lastName,
        email: email,
        password: password,
        confirmPassword: confirmPassword,
        phone: phone,
        bvn: bvn,
        dateOfBirth: dateOfBirth,
        gender: gender,
        agreedToTerms: agreedToTerms,
        showErrorMessages: showErrorMessages,
      );

  /// Transition to result state with API response
  RegistrationState toResult(Either<Failure, RegistrationEntity> result) =>
      RegistrationState.result(
        result,
        firstName: firstName,
        middleName: middleName,
        lastName: lastName,
        email: email,
        password: password,
        confirmPassword: confirmPassword,
        phone: phone,
        bvn: bvn,
        dateOfBirth: dateOfBirth,
        gender: gender,
        agreedToTerms: agreedToTerms,
        showErrorMessages: showErrorMessages,
      );

  /// Form-level validation using InputValidators
  /// Returns true only when all required fields are valid
  bool get formIsValid =>
      InputValidators.validateFirstName(firstName) == null &&
      InputValidators.validateLastName(lastName) == null &&
      InputValidators.validateEmailAddress(email) == null &&
      InputValidators.validatePassword(password) == null &&
      InputValidators.validatePasswordMatch(password, confirmPassword) == null &&
      agreedToTerms;

  /// Check if the state is in loading
  bool get isLoading => this is RegistrationLoading;

  /// Check if the state has a result
  bool get hasResult => this is RegistrationResult;

  /// Get the result if available
  Either<Failure, RegistrationEntity>? get result => switch (this) {
        RegistrationResult(:final Either<Failure, RegistrationEntity> result) =>
          result,
        _ => null,
      };
}
