import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/utils/input_validators.dart';
import '../../domain/entities/entities.dart';
import '../../domain/usecases/usecases.dart';

part 'login_cubit.freezed.dart';
part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({
    required Login login,
    required Verify2FALogin verify2FALogin,
  })  : _login = login,
        _verify2FALogin = verify2FALogin,
        super(const LoginState.initial());

  final Login _login;
  final Verify2FALogin _verify2FALogin;

  /// Called when any input field changes
  void inputChanged({String? customerId, String? password}) {
    emit(
      LoginState.inputChanged(
        customerId: customerId ?? state.customerId,
        password: password ?? state.password,
        showErrorMessages: state.showErrorMessages,
      ),
    );
  }

  /// Called when 2FA code changes
  void twoFactorCodeChanged(String code) {
    if (state is LoginRequires2FA) {
      final LoginRequires2FA current = state as LoginRequires2FA;
      emit(
        LoginState.requires2FA(
          customerId: current.customerId,
          password: current.password,
          twoFactorToken: current.twoFactorToken,
          twoFactorCode: code,
          showErrorMessages: current.showErrorMessages,
        ),
      );
    }
  }

  /// Reset to initial state
  void reset() {
    emit(const LoginState.initial());
  }

  /// Cancel 2FA and go back to login form
  void cancel2FA() {
    emit(
      LoginState.inputChanged(
        customerId: state.customerId,
        password: state.password,
        showErrorMessages: false,
      ),
    );
  }

  /// Clear result state and go back to input form (used after showing error)
  void clearResult() {
    if (state is LoginResult) {
      emit(
        LoginState.inputChanged(
          customerId: state.customerId,
          password: state.password,
          showErrorMessages: false,
        ),
      );
    }
  }

  /// Submit login form
  Future<void> login({
    required String deviceId,
    required String deviceName,
    required String deviceType,
    String? osVersion,
    String? appVersion,
    String? ipAddress,
  }) async {
    // Check if form is valid before proceeding
    if (!state.formIsValid) {
      emit(
        LoginState.inputChanged(
          customerId: state.customerId,
          password: state.password,
          showErrorMessages: true,
        ),
      );
      return;
    }

    emit(state.loading); //the emit will only emit a particular state

    final LoginParams params = LoginParams(
      customerId: state.customerId,
      password: state.password,
      deviceId: deviceId,
      deviceName: deviceName,
      deviceType: deviceType,
      osVersion: osVersion,
      appVersion: appVersion,
      ipAddress: ipAddress,
    );

    final Either<Failure, LoginEntity> result = await _login(params);

    result.fold(
      (Failure failure) => emit(state.toResult(left(failure))),
      (LoginEntity loginEntity) {
        // Check if 2FA is required
        if (loginEntity.requires2FA && loginEntity.twoFactorToken != null) {
          emit(state.toRequires2FA(loginEntity.twoFactorToken!));
        } else {
          emit(state.toResult(right(loginEntity)));
        }
      },
    );
  }

  /// Submit 2FA code
  Future<void> verify2FA({String? ipAddress}) async {
    if (state is! LoginRequires2FA) {
      return;
    }

    final LoginRequires2FA current = state as LoginRequires2FA;

    // Validate 2FA code
    if (!state.is2FACodeValid) {
      emit(
        LoginState.requires2FA(
          customerId: current.customerId,
          password: current.password,
          twoFactorToken: current.twoFactorToken,
          twoFactorCode: current.twoFactorCode,
          showErrorMessages: true,
        ),
      );
      return;
    }

    emit(state.verifying2FA);

    final Verify2FALoginParams params = Verify2FALoginParams(
      twoFactorToken: current.twoFactorToken,
      twoFactorCode: current.twoFactorCode,
      ipAddress: ipAddress,
    );

    final Either<Failure, LoginEntity> result = await _verify2FALogin(params);

    emit(state.toResult(result));
  }
}
