import '../../../core/utils/di.dart';
import '../../../core/utils/http_client.dart';
import '../data/data_sources/auth_remote_data_source.dart';
import '../data/data_sources/auth_remote_data_source_impl.dart';
import '../data/repositories/auth_repository_impl.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/usecases/usecases.dart';
import '../presentation/cubits/cubits.dart';

/// Sets up dependency injection for auth feature.
class AuthDI {
  /// Registers all auth feature dependencies.
  static void register(DI di) {
    // Data Sources
    di.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(client: di<AppHTTPClient>()),
    );

    // Repositories
    di.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(api: di<AuthRemoteDataSource>()),
    );

    // Use Cases
    di.registerLazySingleton<Login>(
      () => Login(di<AuthRepository>()),
    );
    di.registerLazySingleton<Verify2FALogin>(
      () => Verify2FALogin(di<AuthRepository>()),
    );
    di.registerLazySingleton<Logout>(
      () => Logout(di<AuthRepository>()),
    );
    di.registerLazySingleton<RefreshToken>(
      () => RefreshToken(di<AuthRepository>()),
    );
    di.registerLazySingleton<VerifyBvn>(
      () => VerifyBvn(di<AuthRepository>()),
    );
    di.registerLazySingleton<RegisterNewCustomer>(
      () => RegisterNewCustomer(di<AuthRepository>()),
    );
    di.registerLazySingleton<RegisterExistingCustomer>(
      () => RegisterExistingCustomer(di<AuthRepository>()),
    );
    di.registerLazySingleton<VerifyOtp>(
      () => VerifyOtp(di<AuthRepository>()),
    );
    di.registerLazySingleton<ResendOtp>(
      () => ResendOtp(di<AuthRepository>()),
    );
    di.registerLazySingleton<SetPassword>(
      () => SetPassword(di<AuthRepository>()),
    );
    di.registerLazySingleton<ForgotPassword>(
      () => ForgotPassword(di<AuthRepository>()),
    );
    di.registerLazySingleton<VerifyResetCode>(
      () => VerifyResetCode(di<AuthRepository>()),
    );
    di.registerLazySingleton<ResetPassword>(
      () => ResetPassword(di<AuthRepository>()),
    );
    di.registerLazySingleton<ChangePassword>(
      () => ChangePassword(di<AuthRepository>()),
    );
    di.registerLazySingleton<SendEmailVerification>(
      () => SendEmailVerification(di<AuthRepository>()),
    );
    di.registerLazySingleton<VerifyEmail>(
      () => VerifyEmail(di<AuthRepository>()),
    );
    di.registerLazySingleton<SendPhoneVerification>(
      () => SendPhoneVerification(di<AuthRepository>()),
    );
    di.registerLazySingleton<VerifyPhone>(
      () => VerifyPhone(di<AuthRepository>()),
    );

    // Cubits (Factories - new instance each time)
    di.registerFactory<LoginCubit>(
      () => LoginCubit(
        login: di<Login>(),
        verify2FALogin: di<Verify2FALogin>(),
      ),
    );
    di.registerFactory<RegistrationCubit>(
      () => RegistrationCubit(
        registerNewCustomer: di<RegisterNewCustomer>(),
        registerExistingCustomer: di<RegisterExistingCustomer>(),
        resendOtp: di<ResendOtp>(),
      ),
    );
    di.registerFactory<VerifyOtpCubit>(
      () => VerifyOtpCubit(verifyOtp: di<VerifyOtp>(), resendOtp: di<ResendOtp>()),
    );
    
    di.registerFactory<SetPasswordCubit>(
      () => SetPasswordCubit(setPassword: di<SetPassword>()),
    );
    di.registerFactory<PasswordManagementCubit>(
      () => PasswordManagementCubit(
        forgotPassword: di<ForgotPassword>(),
        verifyResetCode: di<VerifyResetCode>(),
        resetPassword: di<ResetPassword>(),
        changePassword: di<ChangePassword>(),
      ),
    );
  
    // Note: AuthSessionCubit is registered as singleton in app_injection.dart
    // for global auth state management
  }
}
