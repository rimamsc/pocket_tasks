/// Base exception class for the application.
class AppException implements Exception {
  const AppException([this.message, this.stackTrace = StackTrace.empty]);

  final String? message;
  final StackTrace? stackTrace;

  @override
  String toString() =>
      message == null ? '$runtimeType' : '$runtimeType($message)';
}

/// Exception thrown when server returns an error response.
class ServerException extends AppException {
  const ServerException(this.statusCode, [super.message]);

  final int statusCode;
}

/// Exception thrown for silent server errors (no logging).
class SilentServerException extends AppException {
  const SilentServerException([super.message]);
}

/// Exception thrown when request times out.
class TimeoutException extends AppException {
  const TimeoutException([super.message, this.duration]);

  final Duration? duration;
}

/// Exception thrown for cache-related errors.
class CacheException extends AppException {
  const CacheException([super.message]);
}

/// Exception thrown for network connectivity issues.
class NetworkException extends AppException {
  const NetworkException([super.message]);
}

/// Exception thrown when KYC verification is required.
/// This is a special 403 error that should NOT trigger logout.
class KycRequiredException extends AppException {
  const KycRequiredException([super.message]);
}
