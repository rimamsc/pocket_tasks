import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pocket_tasks/core/common/entities/auth_tokens_entity.dart';
import 'package:pocket_tasks/core/errors/failure.dart';
import 'package:pocket_tasks/core/handlers/session_handler.dart';
import 'package:pocket_tasks/core/handlers/sign_out_handler.dart';
import 'package:pocket_tasks/core/services/permission_service.dart';
import 'package:pocket_tasks/core/utils/dio_http_client.dart';
import 'package:pocket_tasks/core/utils/http_client.dart';
import 'package:pocket_tasks/features/auth/di/auth_di.dart';
import 'package:pocket_tasks/features/auth/domain/repositories/auth_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/env.dart';
import '../utils/app_di.dart';
import '../utils/di.dart';

/// Global DI instance.
final DI di = AppDI();

/// Initializes all app dependencies.
Future<void> initializeDependencies() async {
  // Core dependencies - Storage
  const FlutterSecureStorage secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true, resetOnError: true),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
  );
  di.registerSingleton<FlutterSecureStorage>(secureStorage);

  // Shared Preferences for theme and other non-sensitive data
  final SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  di.registerSingleton<SharedPreferences>(sharedPreferences);

  
  // Session Handler
  final DefaultUserSessionInformation session = DefaultUserSessionInformation(di<FlutterSecureStorage>());
  await session.load();
  di.registerSingleton<UserSessionInformation>(session);


    // Permission Service
  di.registerLazySingleton<PermissionService>(PermissionService.new);

  // Sign Out Notifier
  di.registerSingleton<RequestSignOutNotifier>(RequestSignOutNotifier());
  di.registerSingleton<RequestSignOutPublisher>(di<RequestSignOutNotifier>());
  di.registerSingleton<RequestSignOutSubscriber>(di<RequestSignOutNotifier>());

  // Dio Client (shared instance)
  di.registerLazySingleton<Dio>(
    () => Dio(
      BaseOptions(
        baseUrl: Env.apiBaseUrl,
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        sendTimeout: const Duration(seconds: 60),
      ),
    ),
  );

    di.registerLazySingleton<AppHTTPClient>(
    () => DioHTTPClient(
      client: di<Dio>(),
      session: di<UserSessionInformation>(),
      requestSignOutPublisher: di<RequestSignOutPublisher>(),
      onTokenRefresh: _createTokenRefreshCallback(),
    ),
  );

  // Feature dependencies
  AuthDI.register(di);
  // ConfigDI.register(di);
  
}


/// This callback is called by DioHTTPClient when a 401 is received.
TokenRefreshCallback _createTokenRefreshCallback() {
  return (String refreshToken) async {
    try {
      // Get the auth repository (will be available due to lazy singleton)
      final AuthRepository authRepo = di<AuthRepository>();
      final UserSessionInformation session = di<UserSessionInformation>();

      // Call the refresh token API
      final Either<Failure, AuthTokensEntity> result = await authRepo.refreshToken(refreshToken: refreshToken);

      return result.fold(
        (Failure failure) {
          // Refresh failed
          return false;
        },
        (AuthTokensEntity tokens) async {
          // Save new tokens to session
          await session.saveTokens(accessToken: tokens.accessToken, refreshToken: tokens.refreshToken);
          return true;
        },
      );
    } catch (_) {
      return false;
    }
  };
}


