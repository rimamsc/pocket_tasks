import 'dart:io';

/// Progress callback type definition.
typedef ProgressCallback = void Function(int count, int total);

/// Form upload document for file uploads.
class FormUploadDocument {
  const FormUploadDocument({
    required this.field,
    required this.file,
  });

  final String field;
  final File file;
}

/// Abstract HTTP client interface.
abstract class AppHTTPClient {
  /// Makes a GET request.
  Future<Map<String, dynamic>> get(
    String url, {
    Map<String, dynamic>? queryParameters,
    ProgressCallback? onReceiveProgress,
  });

  /// Makes a POST request.
  /// [transactionPin] - Optional transaction PIN for protected endpoints.
  Future<Map<String, dynamic>> post(
    String endpoint, {
    required Map<String, dynamic> body,
    String? transactionPin,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  });

  /// Makes a PUT request.
  /// [transactionPin] - Optional transaction PIN for protected endpoints.
  Future<Map<String, dynamic>> put(
    String endpoint, {
    required Map<String, dynamic> body,
    String? transactionPin,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  });

  /// Makes a PATCH request.
  /// [transactionPin] - Optional transaction PIN for protected endpoints.
  Future<Map<String, dynamic>> patch(
    String endpoint, {
    required Map<String, dynamic> body,
    String? transactionPin,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  });

  /// Uploads files.
  /// [transactionPin] - Optional transaction PIN for protected endpoints.
  Future<Map<String, dynamic>> upload(
    String endpoint, {
    required List<FormUploadDocument> files,
    required Map<String, dynamic> body,
    required ProgressCallback onSendProgress,
    required ProgressCallback onReceiveProgress,
    String? transactionPin,
  });

  /// Makes a DELETE request.
  /// [transactionPin] - Optional transaction PIN for protected endpoints.
  Future<Map<String, dynamic>> delete(
    String endpoint, {
    Map<String, dynamic>? body,
    String? transactionPin,
  });
}
