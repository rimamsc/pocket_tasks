/// Utility class to transform raw error messages into user-friendly messages.
///
/// This prevents technical error details (like HTML responses, stack traces,
/// or internal error codes) from being displayed to users.
class ErrorMessageHelper {
  ErrorMessageHelper._();

  static const String _defaultMessage = 'Something went wrong. Please try again.';
  static const String _serverErrorMessage = 'We\'re experiencing technical difficulties. Please try again later.';
  static const String _networkErrorMessage = 'Please check your internet connection and try again.';
  static const String _timeoutMessage = 'The request took too long. Please try again.';

  /// Transforms a raw error message into a user-friendly message.
  ///
  /// [rawMessage] - The original error message from the server or exception
  /// [statusCode] - Optional HTTP status code for more specific messages
  static String getUserFriendlyMessage(String? rawMessage, {int? statusCode}) {
    // For 5xx server errors, always show generic messages (technical errors)
    if (statusCode != null && statusCode >= 500) {
      return _getMessageForStatusCode(statusCode) ?? _serverErrorMessage;
    }

    // For 4xx client errors, prefer the actual backend message if available
    // The backend provides user-friendly messages for validation errors, auth errors, etc.
    if (rawMessage != null && rawMessage.trim().isNotEmpty) {
      // Check if the message looks like HTML (server error pages)
      if (_isHtmlResponse(rawMessage)) {
        return _serverErrorMessage;
      }

      // Check if message contains technical jargon that shouldn't be shown
      if (_containsTechnicalDetails(rawMessage)) {
        // For 4xx errors, use a more specific fallback based on status code
        if (statusCode != null) {
          return _getMessageForStatusCode(statusCode) ?? _defaultMessage;
        }
        return _defaultMessage;
      }

      // Check for common network-related messages
      if (_isNetworkError(rawMessage)) {
        return _networkErrorMessage;
      }

      // Check for timeout-related messages
      if (_isTimeoutError(rawMessage)) {
        return _timeoutMessage;
      }

      // If message is reasonably short and clean, it's probably from the API
      // and intended for users - return it as-is
      if (_isUserFriendlyMessage(rawMessage)) {
        return rawMessage;
      }
    }

    // Fallback to status code message for specific codes without good raw message
    if (statusCode != null) {
      final String? statusMessage = _getMessageForStatusCode(statusCode);
      if (statusMessage != null) {
        return statusMessage;
      }
    }

    // Default fallback
    return _defaultMessage;
  }

  /// Returns a user-friendly message based on HTTP status code.
  static String? _getMessageForStatusCode(int statusCode) {
    switch (statusCode) {
      // Client errors
      case 400:
        return 'Invalid request. Please check your input and try again.';
      case 401:
        return 'Your session has expired. Please log in again.';
      case 403:
        return 'You don\'t have permission to perform this action.';
      case 404:
        return 'The requested resource was not found.';
      case 408:
        return _timeoutMessage;
      case 409:
        return 'A conflict occurred. Please refresh and try again.';
      case 422:
        return 'The provided data is invalid. Please check and try again.';
      case 429:
        return 'Too many requests. Please wait a moment and try again.';

      // Server errors
      case 500:
        return _serverErrorMessage;
      case 501:
        return _serverErrorMessage;
      case 502:
        return _serverErrorMessage;
      case 503:
        return 'Service temporarily unavailable. Please try again later.';
      case 504:
        return 'The server took too long to respond. Please try again.';

      default:
        // For 5xx errors not explicitly handled
        if (statusCode >= 500 && statusCode < 600) {
          return _serverErrorMessage;
        }
        return null; // Let the message parsing handle it
    }
  }

  /// Checks if the response looks like HTML (error page from server/proxy).
  static bool _isHtmlResponse(String message) {
    final String lower = message.toLowerCase();
    return lower.contains('<!doctype') ||
        lower.contains('<html') ||
        lower.contains('<head>') ||
        lower.contains('<body>') ||
        lower.contains('</html>') ||
        lower.contains('ngrok') ||
        lower.contains('cloudflare');
  }

  /// Checks if the message contains technical details not suitable for users.
  static bool _containsTechnicalDetails(String message) {
    final String lower = message.toLowerCase();
    return lower.contains('exception') ||
        lower.contains('stacktrace') ||
        lower.contains('stack trace') ||
        lower.contains('dio') ||
        lower.contains('socket') ||
        lower.contains('requestoptions') ||
        lower.contains('validatestatus') ||
        lower.contains('status code of') ||
        lower.contains('developer.mozilla') ||
        lower.contains('in order to resolve') ||
        lower.contains('verify and fix') ||
        lower.contains('server code') ||
        lower.contains('http://') ||
        lower.contains('https://') ||
        message.contains('package:') ||
        message.contains('.dart:') ||
        message.contains('#0 ') || // Stack trace line
        message.contains('<asynchronous suspension>');
  }

  /// Checks if the error is network-related.
  static bool _isNetworkError(String message) {
    final String lower = message.toLowerCase();
    return lower.contains('no internet') ||
        lower.contains('network') ||
        lower.contains('connection failed') ||
        lower.contains('unable to connect') ||
        lower.contains('unreachable') ||
        lower.contains('socketexception') ||
        lower.contains('failed host lookup');
  }

  /// Checks if the error is timeout-related.
  static bool _isTimeoutError(String message) {
    final String lower = message.toLowerCase();
    return lower.contains('timeout') ||
        lower.contains('timed out') ||
        lower.contains('time out') ||
        lower.contains('took too long');
  }

  /// Checks if the message appears to be user-friendly.
  /// User-friendly messages are typically:
  /// - Short (under 200 characters)
  /// - Don't contain code-like patterns
  /// - Start with a capital letter or are a simple phrase
  static bool _isUserFriendlyMessage(String message) {
    // Too long messages are likely technical
    if (message.length > 200) {
      return false;
    }

    // Contains newlines (likely technical/formatted error)
    if (message.contains('\n')) {
      return false;
    }

    // Contains brackets/braces (likely JSON or code)
    if (message.contains('{') || message.contains('[') || message.contains('(')) {
      // Exception: simple parenthetical remarks are okay
      final int parenCount = '('.allMatches(message).length;
      if (parenCount > 1) {
        return false;
      }
    }

    return true;
  }
}
