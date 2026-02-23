part of 'auth_session_cubit.dart';

@freezed
sealed class AuthSessionState with _$AuthSessionState {
  const factory AuthSessionState.initial() = AuthSessionInitial;
  const factory AuthSessionState.authenticated({
    required AuthTokensEntity tokens,
  }) = AuthSessionAuthenticated;
  const factory AuthSessionState.unauthenticated() = AuthSessionUnauthenticated;
  const factory AuthSessionState.refreshing() = AuthSessionRefreshing;
  const factory AuthSessionState.failure({required Failure failure}) =
      AuthSessionFailure;
}
