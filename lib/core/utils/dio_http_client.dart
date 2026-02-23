import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart' hide ProgressCallback;

import '../errors/exceptions.dart';
import '../handlers/session_handler.dart';
import '../handlers/sign_out_handler.dart';
import 'app_log.dart';
import 'http_client.dart';

/// Callback type for token refresh operation.
/// Returns true if refresh was successful, false otherwise.
typedef TokenRefreshCallback = Future<bool> Function(String refreshToken);

/// Dio-based implementation of the HTTP client.
class DioHTTPClient implements AppHTTPClient {
  DioHTTPClient({
    required Dio client,
    required UserSessionInformation session,
    required RequestSignOutPublisher requestSignOutPublisher,
    TokenRefreshCallback? onTokenRefresh,
  }) : _client = client,
       _session = session,
       _requestSignOutPublisher = requestSignOutPublisher,
       _onTokenRefresh = onTokenRefresh {
    _addInterceptors();
  }

  final Dio _client;
  final UserSessionInformation _session;
  final RequestSignOutPublisher _requestSignOutPublisher;
  final TokenRefreshCallback? _onTokenRefresh;

  /// Flag to prevent multiple simultaneous refresh attempts
  bool _isRefreshing = false;

  @override
  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    ProgressCallback? onReceiveProgress,
  }) {
    return _makeRequest(
      endpoint: endpoint,
      queryParameters: queryParameters,
      onReceiveProgress: onReceiveProgress,
      requestMethod: _RequestMethod.get,
    );
  }

  @override
  Future<Map<String, dynamic>> post(
    String endpoint, {
    required Map<String, dynamic> body,
    String? transactionPin,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) => _makeRequest(
    endpoint: endpoint,
    body: body,
    transactionPin: transactionPin,
    onSendProgress: onSendProgress,
    onReceiveProgress: onReceiveProgress,
    requestMethod: _RequestMethod.post,
  );

  @override
  Future<Map<String, dynamic>> put(
    String endpoint, {
    required Map<String, dynamic> body,
    String? transactionPin,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) => _makeRequest(
    endpoint: endpoint,
    body: body,
    transactionPin: transactionPin,
    onSendProgress: onSendProgress,
    onReceiveProgress: onReceiveProgress,
    requestMethod: _RequestMethod.put,
  );

  @override
  Future<Map<String, dynamic>> patch(
    String endpoint, {
    required Map<String, dynamic> body,
    String? transactionPin,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) => _makeRequest(
    endpoint: endpoint,
    body: body,
    transactionPin: transactionPin,
    onSendProgress: onSendProgress,
    onReceiveProgress: onReceiveProgress,
    requestMethod: _RequestMethod.patch,
  );

  @override
  Future<Map<String, dynamic>> delete(
    String endpoint, {
    Map<String, dynamic>? body,
    String? transactionPin,
  }) => _makeRequest(
    endpoint: endpoint,
    body: body,
    transactionPin: transactionPin,
    requestMethod: _RequestMethod.delete,
  );

  @override
  Future<Map<String, dynamic>> upload(
    String endpoint, {
    required List<FormUploadDocument> files,
    required Map<String, dynamic> body,
    required ProgressCallback onSendProgress,
    required ProgressCallback onReceiveProgress,
    String? transactionPin,
  }) => _makeRequest(
    endpoint: endpoint,
    body: body,
    uploads: files,
    transactionPin: transactionPin,
    onSendProgress: onSendProgress,
    onReceiveProgress: onReceiveProgress,
    requestMethod: _RequestMethod.post,
  );

  Future<Map<String, dynamic>> _makeRequest({
    required String endpoint,
    required String requestMethod,
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParameters,
    List<FormUploadDocument>? uploads,
    String? transactionPin,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      dynamic data = body;

      // Log request details
      AppLog.i('==================== HTTP REQUEST ====================');
      AppLog.i('Base URL: ${_client.options.baseUrl}');
      AppLog.i('[$requestMethod] $endpoint');
      AppLog.i('Full URL: ${_client.options.baseUrl}$endpoint');
      if (queryParameters != null && queryParameters.isNotEmpty) {
        AppLog.i('Query Parameters: $queryParameters');
      }
      if (body != null) {
        AppLog.i('Request Body: ${jsonEncode(body)}');
      }
      if (transactionPin != null) {
        AppLog.i('Transaction PIN: [PROVIDED]');
      }

      // Handle file uploads
      if (uploads != null && uploads.isNotEmpty) {
        AppLog.i('Files: ${uploads.map((FormUploadDocument f) => f.toString()).join(', ')}');
        data = FormData()
          ..fields.addAll(
            body?.isEmpty ?? true
                ? <MapEntry<String, String>>[]
                : body!.keys.map((String key) => MapEntry<String, String>(key, body[key].toString())),
          )
          ..files.addAll(
            uploads.map(
              (FormUploadDocument uploadDocument) => MapEntry<String, MultipartFile>(
                uploadDocument.field,
                MultipartFile.fromFileSync(uploadDocument.file.path),
              ),
            ),
          );
      }

      // Build extra headers for this request
      final Map<String, dynamic> extraHeaders = <String, dynamic>{};
      if (transactionPin != null && transactionPin.isNotEmpty) {
        extraHeaders['X-Transaction-Pin'] = transactionPin;
      }

      final Response<dynamic> response = await _client.request<dynamic>(
        endpoint,
        queryParameters: queryParameters,
        onReceiveProgress: onReceiveProgress,
        onSendProgress: onSendProgress,
        options: Options(
          method: requestMethod,
          headers: extraHeaders.isNotEmpty ? extraHeaders : null,
          // Handle redirects properly - follow redirects automatically
          followRedirects: true,
          maxRedirects: 5,
          // Validate status to accept 2xx and 3xx responses
          validateStatus: (int? status) {
            return status != null && status < 400;
          },
        ),
        data: data,
      );

      // Log response
      AppLog.i('==================== HTTP RESPONSE ===================');
      AppLog.i('[${response.statusCode}] $endpoint');

      // Handle response types
      if (response.data != null) {
        late Map<String, dynamic> responseData;
        if (response.data is Map) {
          responseData = response.data as Map<String, dynamic>;
        } else if (response.data is List) {
          responseData = <String, dynamic>{'data': response.data};
        } else if (response.data is String) {
          try {
            responseData = jsonDecode(response.data as String) as Map<String, dynamic>;
          } catch (_) {
            responseData = <String, dynamic>{'raw': response.data};
          }
        } else {
          AppLog.i('Response Data: ${response.data}');
          return <String, dynamic>{};
        }

        AppLog.i('Response Data: $responseData');
        AppLog.i('======================================================');

        // Return the raw response - let remote data sources handle extraction
        return responseData;
      }
      AppLog.i('Response Data: null');
      AppLog.i('======================================================');
      return <String, dynamic>{};
    } on DioException catch (error) {
      _handleDioException(error, endpoint);
    } catch (error, stackTrace) {
      AppLog.e(error, stackTrace);
      throw AppException('$error', stackTrace);
    }
  }

  /// Extracts error message from response data.
  /// Handles both String and List message formats from backend.
  String _extractErrorMessage(dynamic responseData, String? fallbackMessage) {
    if (responseData is Map) {
      final dynamic message = responseData['message'];
      if (message is String) {
        return message;
      }
      if (message is List && message.isNotEmpty) {
        return message.first.toString();
      }
    }
    return fallbackMessage ?? 'Something went wrong';
  }

  Never _handleDioException(DioException error, String endpoint) {
    // Log error details
    AppLog.i('==================== HTTP ERROR ======================');
    AppLog.i('[${error.response?.statusCode ?? 'UNKNOWN'}] $endpoint');
    AppLog.i('Error Type: ${error.type}');
    AppLog.i('Error Message: ${error.message}');
    if (error.response?.data != null) {
      try {
        AppLog.i('Response Data: ${jsonEncode(error.response?.data)}');
      } catch (_) {
        AppLog.i('Response Data: ${error.response?.data}');
      }
    }
    AppLog.i('======================================================');

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        throw TimeoutException(error.message, _client.options.connectTimeout);
      case DioExceptionType.sendTimeout:
        throw TimeoutException(error.message, _client.options.sendTimeout);
      case DioExceptionType.receiveTimeout:
        throw TimeoutException(error.message, _client.options.receiveTimeout);
      case DioExceptionType.badResponse:
        final String errorMessage = _extractErrorMessage(error.response?.data, error.message);
        final int statusCode = error.response?.statusCode ?? HttpStatus.internalServerError;
        // Check for KYC-related 403 errors and throw specific exception
        if (statusCode == HttpStatus.forbidden && _isKycRelatedError(error.response?.data)) {
          throw KycRequiredException(errorMessage);
        }
        throw ServerException(statusCode, errorMessage);
      case DioExceptionType.unknown:
        if (error.message != null && error.message!.contains('SocketException')) {
          throw const AppException('No Internet');
        }
        throw const AppException();
      case DioExceptionType.badCertificate:
        throw const AppException('Incorrect certificate.');
      case DioExceptionType.cancel:
        throw const AppException('Request cancelled.');
      case DioExceptionType.connectionError:
        throw const AppException('There was an error connecting to server.');
    }
  }

  void _addInterceptors() {
    _client.interceptors.add(
      QueuedInterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) async {
          final String? token = _session.token;
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          options.headers['Content-Type'] = 'application/json';
          options.headers['Accept'] = 'application/json';

          // Log headers being sent
          AppLog.i('Headers: ${options.headers}');

          handler.next(options);
        },
        onResponse: (Response<dynamic> response, ResponseInterceptorHandler handler) {
          // Log successful responses that go through interceptor
          AppLog.i('Response intercepted: [${response.statusCode}] ${response.requestOptions.path}');
          handler.next(response);
        },
        onError: (DioException error, ErrorInterceptorHandler handler) async {
          final int statusCode = error.response?.statusCode ?? HttpStatus.internalServerError;

          AppLog.i('Error intercepted: [$statusCode] ${error.requestOptions.path}');

          // Handle authentication errors globally
          switch (statusCode) {
            case HttpStatus.forbidden:
              // Check if this is a KYC-related 403 error
              final bool isKycError = _isKycRelatedError(error.response?.data);
              if (isKycError) {
                AppLog.i('KYC verification required - NOT signing out');
                // Don't sign out for KYC errors, just pass the error through
                handler.next(error);
              } else {
                AppLog.i('User banned - triggering sign out');
                _requestSignOutPublisher.notify(RequestSignOutReason.banned);
                handler.next(error);
              }

            case HttpStatus.unauthorized:
              AppLog.i('Unauthorized - attempting token refresh');
              // Attempt to refresh token before signing out
              final bool refreshed = await _attemptTokenRefresh();

              if (refreshed) {
                AppLog.i('Token refreshed successfully - retrying request');
                // Token refreshed successfully - retry the original request
                try {
                  final RequestOptions requestOptions = error.requestOptions;
                  // Update the Authorization header with new token
                  requestOptions.headers['Authorization'] = 'Bearer ${_session.token}';

                  final Response<dynamic> response = await _client.fetch(requestOptions);
                  handler.resolve(response);
                } on DioException catch (retryError) {
                  AppLog.i('Retry failed after token refresh');
                  // Retry failed - proceed with error
                  handler.next(retryError);
                }
              } else {
                AppLog.i('Token refresh failed - triggering sign out');
                // Token refresh failed - sign out user
                _requestSignOutPublisher.notify(RequestSignOutReason.invalidToken);
                handler.next(error);
              }

            default:
              handler.next(error);
          }
        },
      ),
    );
  }

  /// Checks if a 403 error is KYC-related.
  /// KYC errors should not trigger logout - they should be handled in the UI.
  bool _isKycRelatedError(dynamic responseData) {
    if (responseData == null) {
      return false;
    }

    String errorMessage = '';
    String errorType = '';

    if (responseData is Map) {
      // Extract message
      final dynamic message = responseData['message'];
      if (message is String) {
        errorMessage = message.toLowerCase();
      } else if (message is List && message.isNotEmpty) {
        errorMessage = message.first.toString().toLowerCase();
      }
      // Extract error type
      final dynamic error = responseData['error'];
      if (error is String) {
        errorType = error.toLowerCase();
      }
    }

    // Check for KYC-related keywords in the error message or type
    const List<String> kycKeywords = <String>[
      'kyc',
      'verification required',
      'complete your kyc',
      'kyc verification',
      'verify your account',
      'profile completion',
      'complete your profile',
    ];

    for (final String keyword in kycKeywords) {
      if (errorMessage.contains(keyword) || errorType.contains(keyword)) {
        return true;
      }
    }

    return false;
  }

  /// Attempts to refresh the access token using the stored refresh token.
  /// Returns true if refresh was successful, false otherwise.
  Future<bool> _attemptTokenRefresh() async {
    // Prevent multiple simultaneous refresh attempts
    if (_isRefreshing) {
      return false;
    }

    final String? refreshToken = _session.refreshToken;
    if (refreshToken == null || refreshToken.isEmpty) {
      return false;
    }

    // Check if refresh callback is available
    if (_onTokenRefresh == null) {
      return false;
    }

    _isRefreshing = true;

    try {
      final bool success = await _onTokenRefresh(refreshToken);
      return success;
    } catch (_) {
      return false;
    } finally {
      _isRefreshing = false;
    }
  }
}

/// HTTP request methods.
class _RequestMethod {
  static const String post = 'POST';
  static const String get = 'GET';
  static const String delete = 'DELETE';
  static const String put = 'PUT';
  static const String patch = 'PATCH';
}
