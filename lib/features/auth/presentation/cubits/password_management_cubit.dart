import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/utils/input_validators.dart';
import '../../domain/usecases/usecases.dart';

part 'password_management_cubit.freezed.dart';
part 'password_management_state.dart';

class PasswordManagementCubit extends Cubit<PasswordManagementState> {
  PasswordManagementCubit({
    required ChangePassword changePassword,
    required ForgotPassword forgotPassword,
    required VerifyResetCode verifyResetCode,
    required ResetPassword resetPassword,
  })  : _changePassword = changePassword,
        _forgotPassword = forgotPassword,
        _verifyResetCode = verifyResetCode,
        _resetPassword = resetPassword,
        super(const PasswordManagementState.initial());

  final ChangePassword _changePassword;
  final ForgotPassword _forgotPassword;
  final VerifyResetCode _verifyResetCode;
  final ResetPassword _resetPassword;

  /// Called when any input field changes
  void inputChanged({
    String? email,
    String? resetCode,
    String? currentPassword,
    String? newPassword,
    String? confirmPassword,
  }) {
    emit(
      PasswordManagementState.inputChanged(
        email: email ?? state.email,
        resetCode: resetCode ?? state.resetCode,
        currentPassword: currentPassword ?? state.currentPassword,
        newPassword: newPassword ?? state.newPassword,
        confirmPassword: confirmPassword ?? state.confirmPassword,
        showErrorMessages: state.showErrorMessages,
      ),
    );
  }

  /// Set email (used when navigating from forgot password to verify code screen)
  void setEmail(String email) {
    emit(
      PasswordManagementState.inputChanged(
        email: email,
        resetCode: state.resetCode,
        currentPassword: state.currentPassword,
        newPassword: state.newPassword,
        confirmPassword: state.confirmPassword,
        showErrorMessages: state.showErrorMessages,
      ),
    );
  }

  /// Reset to initial state
  void reset() {
    emit(const PasswordManagementState.initial());
  }

  /// Clear result state and go back to input state
  void clearResult() {
    if (state is PasswordManagementResult) {
      emit(
        PasswordManagementState.inputChanged(
          email: state.email,
          resetCode: state.resetCode,
          currentPassword: state.currentPassword,
          newPassword: state.newPassword,
          confirmPassword: state.confirmPassword,
          showErrorMessages: state.showErrorMessages,
        ),
      );
    }
  }

  /// Submit change password
  Future<void> changePassword() async {
    // Check if form is valid before proceeding
    if (!state.changePasswordFormIsValid) {
      emit(
        PasswordManagementState.inputChanged(
          email: state.email,
          resetCode: state.resetCode,
          currentPassword: state.currentPassword,
          newPassword: state.newPassword,
          confirmPassword: state.confirmPassword,
          showErrorMessages: true,
        ),
      );
      return;
    }

    emit(state.loading);

    final ChangePasswordParams params = ChangePasswordParams(
      currentPassword: state.currentPassword,
      newPassword: state.newPassword,
    );

    final Either<Failure, Unit> result = await _changePassword(params);

    emit(state.toResult(result));
  }

  /// Submit forgot password
  Future<void> forgotPassword() async {
    // Check if form is valid before proceeding
    if (!state.forgotPasswordFormIsValid) {
      emit(
        PasswordManagementState.inputChanged(
          email: state.email,
          resetCode: state.resetCode,
          currentPassword: state.currentPassword,
          newPassword: state.newPassword,
          confirmPassword: state.confirmPassword,
          showErrorMessages: true,
        ),
      );
      return;
    }

    emit(state.loading);

    final Either<Failure, Unit> result = await _forgotPassword(email: state.email);

    emit(state.toResult(result));
  }

  /// Submit verify reset code
  Future<void> verifyResetCode() async {
    // Check if form is valid before proceeding
    if (!state.verifyResetCodeFormIsValid) {
      emit(
        PasswordManagementState.inputChanged(
          email: state.email,
          resetCode: state.resetCode,
          currentPassword: state.currentPassword,
          newPassword: state.newPassword,
          confirmPassword: state.confirmPassword,
          showErrorMessages: true,
        ),
      );
      return;
    }

    emit(state.loading);

    final VerifyResetCodeParams params = VerifyResetCodeParams(
      email: state.email,
      code: state.resetCode,
    );

    final Either<Failure, Unit> result = await _verifyResetCode(params);

    emit(state.toResult(result));
  }

  /// Submit reset password
  Future<void> resetPassword() async {
    // Check if form is valid before proceeding
    if (!state.resetPasswordFormIsValid) {
      emit(
        PasswordManagementState.inputChanged(
          email: state.email,
          resetCode: state.resetCode,
          currentPassword: state.currentPassword,
          newPassword: state.newPassword,
          confirmPassword: state.confirmPassword,
          showErrorMessages: true,
        ),
      );
      return;
    }

    emit(state.loading);

    final ResetPasswordParams params = ResetPasswordParams(
      email: state.email,
      code: state.resetCode,
      newPassword: state.newPassword,
    );

    final Either<Failure, Unit> result = await _resetPassword(params);

    emit(state.toResult(result));
  }
}
