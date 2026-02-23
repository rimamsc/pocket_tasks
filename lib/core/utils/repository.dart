import 'dart:async';

import 'package:dartz/dartz.dart';

import '../errors/exceptions.dart';
import '../errors/failure.dart';
import 'app_log.dart';
import 'error_message_helper.dart';

/// Base repository class with error handling.
abstract class Repository {
  /// Wraps an async request with error handling.
  /// All error messages are transformed to user-friendly messages.
  Future<Either<Failure, T>> makeRequest<T>(
    Future<T> Function() request, {
    Duration? duration,
    Future<T> Function()? onTimeOut,
  }) async {
    try {
      final T response = await request().timeout(
        duration ?? const Duration(seconds: 60),
        onTimeout: () async {
          if (onTimeOut != null) {
            return onTimeOut();
          }
          throw TimeoutException(null, duration);
        },
      );
      return right(response);
    } on KycRequiredException catch (exception, stackTrace) {
      AppLog.error(exception, stackTrace);
      return left(Failure.kycRequired(
        message: ErrorMessageHelper.getUserFriendlyMessage(
          exception.message,
          statusCode: 403,
        ),
      ));
    } on SilentServerException catch (exception) {
      return left(Failure.generic(
        message: ErrorMessageHelper.getUserFriendlyMessage(exception.message),
      ));
    } on ServerException catch (exception, stackTrace) {
      AppLog.error(exception, stackTrace);
      return left(
        Failure.server(
          statusCode: exception.statusCode,
          message: ErrorMessageHelper.getUserFriendlyMessage(
            exception.message,
            statusCode: exception.statusCode,
          ),
        ),
      );
    } on TimeoutException catch (exception, stackTrace) {
      AppLog.error(exception, stackTrace);
      return left(Failure.timeout(
        message: ErrorMessageHelper.getUserFriendlyMessage(
          exception.message,
          statusCode: 408,
        ),
      ));
    } on NetworkException catch (exception, stackTrace) {
      AppLog.error(exception, stackTrace);
      return left(const Failure.network());
    } on CacheException catch (exception, stackTrace) {
      AppLog.error(exception, stackTrace);
      return left(Failure.cache(
        message: ErrorMessageHelper.getUserFriendlyMessage(exception.message),
      ));
    } on AppException catch (exception, stackTrace) {
      AppLog.error(exception, stackTrace);
      return left(Failure.client(
        message: ErrorMessageHelper.getUserFriendlyMessage(exception.message),
      ));
    } catch (error, stackTrace) {
      AppLog.error(error, stackTrace);
      return left(Failure.generic(
        message: ErrorMessageHelper.getUserFriendlyMessage(error.toString()),
      ));
    }
  }
}
