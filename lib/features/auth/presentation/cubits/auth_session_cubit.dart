import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/common/entities/auth_tokens_entity.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/handlers/session_handler.dart';
import '../../domain/usecases/usecases.dart';

part 'auth_session_cubit.freezed.dart';
part 'auth_session_state.dart';

class AuthSessionCubit extends Cubit<AuthSessionState> {
  AuthSessionCubit({
    required RefreshToken refreshToken,
    required Logout logout,
    required UserSessionInformation sessionHandler,
  }) : _refreshToken = refreshToken,
       _logout = logout,
       _sessionHandler = sessionHandler,
       super(const AuthSessionState.initial());

  final RefreshToken _refreshToken;
  final Logout _logout;
  final UserSessionInformation _sessionHandler;

  void setAuthenticated(AuthTokensEntity tokens) {
    emit(AuthSessionState.authenticated(tokens: tokens));
  }

  Future<void> setUnauthenticated() async {
    // Clear local session data
    await _sessionHandler.clear();
    emit(const AuthSessionState.unauthenticated());
  }

  Future<void> refreshToken({required String refreshToken}) async {
    emit(const AuthSessionState.refreshing());

    final Either<Failure, AuthTokensEntity> result = await _refreshToken(refreshToken: refreshToken);

    await result.fold(
      (Failure failure) async {
        emit(AuthSessionState.failure(failure: failure));
        // Clear session on refresh failure (token is invalid)
        await _sessionHandler.clear();
        emit(const AuthSessionState.unauthenticated());
      },
      (AuthTokensEntity tokens) async {
        // Save new tokens to session storage so DioHTTPClient can use them
        await _sessionHandler.saveTokens(accessToken: tokens.accessToken, refreshToken: tokens.refreshToken);
        emit(AuthSessionState.authenticated(tokens: tokens));
      },
    );
  }

  Future<void> logout({String? refreshToken}) async {
    // Always clear local session data regardless of API result
    await _sessionHandler.clear();

    final Either<Failure, Unit> result = await _logout(refreshToken: refreshToken);

    result.fold((Failure failure) {
      // Still set unauthenticated even on API failure since local session is cleared
      emit(const AuthSessionState.unauthenticated());
    }, (Unit _) => emit(const AuthSessionState.unauthenticated()));
  }

  void reset() {
    emit(const AuthSessionState.initial());
  }
}
