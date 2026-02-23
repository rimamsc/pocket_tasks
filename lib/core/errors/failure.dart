import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';

/// Represents a failure in the application.
/// Uses Freezed for union types and pattern matching.
@freezed
sealed class Failure with _$Failure {
  const Failure._();

  /// Server error with status code.
  const factory Failure.server({
    required int statusCode,
    @Default('Something went wrong.') String message,
  }) = ServerError;

  /// Client-side error.
  const factory Failure.client({
    @Default('Something went wrong.') String message,
  }) = ClientError;

  /// Request timeout error.
  const factory Failure.timeout({
    @Default('The request timed out.') String message,
  }) = TimeOutError;

  /// Generic error.
  const factory Failure.generic({
    @Default('Something went wrong.') String message,
  }) = GenericError;

  /// Network connectivity error.
  const factory Failure.network({
    @Default('No internet connection.') String message,
  }) = NetworkError;

  /// Cache error.
  const factory Failure.cache({
    @Default('Cache error occurred.') String message,
  }) = CacheError;

  /// KYC verification required error.
  const factory Failure.kycRequired({
    @Default('Please complete your KYC verification to proceed.') String message,
  }) = KycRequiredError;
}
