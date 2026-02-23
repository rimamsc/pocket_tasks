import 'package:flutter/foundation.dart';

/// Application logging utility.
///
/// Provides structured logging with different severity levels.
/// Logs are only printed in debug mode to avoid exposing sensitive
/// information in production builds.
class AppLog {
  AppLog._();

  static bool _initialized = false;

  /// Initialize the logger.
  /// Call this in main() before using the logger.
  static void init() {
    if (_initialized) {
      return;
    }
    _initialized = true;
    i('AppLog initialized');
  }

  /// Shorthand for info logging - logs any object.
  /// Most commonly used for HTTP request/response logging.
  static void i(Object? message, {String? name}) {
    if (kDebugMode) {
      final String tag = name ?? 'INFO';
      debugPrint('[$tag] ${message?.toString() ?? 'null'}');
    }
  }

  /// Shorthand for error logging with optional stack trace.
  static void e(Object error, [StackTrace? stackTrace]) {
    if (kDebugMode) {
      debugPrint('[ERROR] $error');
      if (stackTrace != null) {
        debugPrint(stackTrace.toString());
      }
    }
  }

  /// Logs debug messages.
  static void debug(String message, {String? name}) {
    if (kDebugMode) {
      debugPrint('[${name ?? 'DEBUG'}] $message');
    }
  }

  /// Logs info messages.
  static void info(String message, {String? name}) {
    if (kDebugMode) {
      debugPrint('[${name ?? 'INFO'}] $message');
    }
  }

  /// Logs warning messages.
  static void warning(String message, {String? name}) {
    if (kDebugMode) {
      debugPrint('[${name ?? 'WARNING'}] $message');
    }
  }

  /// Logs error messages with optional stack trace.
  static void error(Object error, [StackTrace? stackTrace]) {
    if (kDebugMode) {
      debugPrint('[ERROR] $error');
      if (stackTrace != null) {
        debugPrint(stackTrace.toString());
      }
    }
  }

  /// Logs an exception with stack trace.
  static void exception(Object exception, StackTrace stackTrace, {String? name}) {
    if (kDebugMode) {
      debugPrint('[${name ?? 'EXCEPTION'}] $exception');
      debugPrint(stackTrace.toString());
    }
  }

  /// Logs HTTP request details.
  static void request({
    required String method,
    required String endpoint,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParameters,
  }) {
    if (!kDebugMode) {
      return;
    }

    i('==================== HTTP REQUEST ====================');
    i('[$method] $endpoint');
    if (queryParameters != null && queryParameters.isNotEmpty) {
      i('Query: $queryParameters');
    }
    if (headers != null) {
      i('Headers: $headers');
    }
    if (body != null) {
      i('Body: $body');
    }
    i('======================================================');
  }

  /// Logs HTTP response details.
  static void response({
    required int statusCode,
    required String endpoint,
    dynamic data,
  }) {
    if (!kDebugMode) {
      return;
    }

    i('==================== HTTP RESPONSE ===================');
    i('[$statusCode] $endpoint');
    if (data != null) {
      i('Data: $data');
    }
    i('======================================================');
  }

  /// Logs HTTP error details.
  static void httpError({
    required int? statusCode,
    required String endpoint,
    dynamic error,
    dynamic responseData,
  }) {
    if (!kDebugMode) {
      return;
    }

    i('==================== HTTP ERROR ======================');
    i('[${statusCode ?? 'UNKNOWN'}] $endpoint');
    if (error != null) {
      i('Error: $error');
    }
    if (responseData != null) {
      i('Response: $responseData');
    }
    i('======================================================');
  }
}
