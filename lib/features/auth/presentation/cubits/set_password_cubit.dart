import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/utils/input_validators.dart';
import '../../domain/entities/entities.dart';
import '../../domain/usecases/usecases.dart';

part 'set_password_cubit.freezed.dart';
part 'set_password_state.dart';

class SetPasswordCubit extends Cubit<SetPasswordState> {
  SetPasswordCubit({required SetPassword setPassword})
      : _setPassword = setPassword,
        super(const SetPasswordState.initial());

  final SetPassword _setPassword;

  /// Called when input fields change
  void inputChanged({
    String? password,
    String? confirmPassword,
  }) {
    emit(
      SetPasswordState.inputChanged(
        password: password ?? state.password,
        confirmPassword: confirmPassword ?? state.confirmPassword,
        showErrorMessages: state.showErrorMessages,
      ),
    );
  }

  /// Reset to initial state
  void reset() {
    emit(const SetPasswordState.initial());
  }

  /// Set password
  Future<void> setPassword({
    required String passwordSetupToken,
    required String deviceId,
    required String deviceName,
    required String deviceType,
  }) async {
    // Check if form is valid before proceeding
    if (!state.formIsValid) {
      emit(
        SetPasswordState.inputChanged(
          password: state.password,
          confirmPassword: state.confirmPassword,
          showErrorMessages: true,
        ),
      );
      return;
    }

    emit(state.loading);

    final SetPasswordParams params = SetPasswordParams(
      passwordSetupToken: passwordSetupToken,
      password: state.password,
      deviceId: deviceId,
      deviceName: deviceName,
      deviceType: deviceType,
    );

    final Either<Failure, VerifyOtpEntity> result = await _setPassword(params);

    emit(state.toResult(result));
  }
}
