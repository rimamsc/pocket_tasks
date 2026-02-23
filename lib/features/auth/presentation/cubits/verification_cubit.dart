import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/utils/input_validators.dart';
import '../../domain/usecases/usecases.dart';

part 'verification_cubit.freezed.dart';
part 'verification_state.dart';

class VerificationCubit extends Cubit<VerificationState> {
  VerificationCubit({
    required SendEmailVerification sendEmailVerification,
    required VerifyEmail verifyEmail,
    
  })  : _sendEmailVerification = sendEmailVerification,
        _verifyEmail = verifyEmail,
       
        super(const VerificationState.initial());

  final SendEmailVerification _sendEmailVerification;
  final VerifyEmail _verifyEmail;

  /// Called when verification code input changes
  void inputChanged({String? code}) {
    emit(
      VerificationState.inputChanged(
        code: code ?? state.code,
        showErrorMessages: state.showErrorMessages,
      ),
    );
  }

  /// Reset to initial state
  void reset() {
    emit(const VerificationState.initial());
  }

  /// Send email verification
  Future<void> sendEmailVerification() async {
    emit(state.loading);

    final Either<Failure, Unit> result = await _sendEmailVerification();

    emit(state.toResult(result));
  }

  /// Verify email with token
  Future<void> verifyEmail({required String token}) async {
    emit(state.loading);

    final Either<Failure, Unit> result = await _verifyEmail(token: token);

    emit(state.toResult(result));
  }

}
