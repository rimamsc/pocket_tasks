import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/utils/input_validators.dart';
import '../../domain/entities/entities.dart';
import '../../domain/usecases/usecases.dart';

part 'verify_otp_cubit.freezed.dart';
part 'verify_otp_state.dart';

class VerifyOtpCubit extends Cubit<VerifyOtpState> {
  VerifyOtpCubit({required VerifyOtp verifyOtp, required ResendOtp resendOtp})
    : _verifyOtp = verifyOtp,
      _resendOtp = resendOtp,
      super(const VerifyOtpState.initial());

  final VerifyOtp _verifyOtp;
  final ResendOtp _resendOtp;
  Timer? _countdownTimer;

  static const int _countdownDuration = 120; // 120 seconds (2 minutes)

  /// Start countdown timer
  void startCountdown() {
    _countdownTimer?.cancel();
    _emitWithCountdown(_countdownDuration);

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      final int newTime = state.remainingTime - 1;
      if (newTime <= 0) {
        timer.cancel();
        _emitWithCountdown(0);
      } else {
        _emitWithCountdown(newTime);
      }
    });
  }

  void _emitWithCountdown(int remainingTime) {
    emit(
      VerifyOtpState.inputChanged(
        otp: state.otp,
        showErrorMessages: state.showErrorMessages,
        remainingTime: remainingTime,
        isResending: state.isResending,
      ),
    );
  }

  /// Called when OTP input changes
  void inputChanged({required String otp}) {
    emit(
      VerifyOtpState.inputChanged(
        otp: otp,
        showErrorMessages: state.showErrorMessages,
        remainingTime: state.remainingTime,
        isResending: state.isResending,
      ),
    );
  }

  /// Reset to initial state
  void reset() {
    _countdownTimer?.cancel();
    emit(const VerifyOtpState.initial());
  }

  /// Resend OTP
  Future<void> resendOtp({required String registrationToken}) async {
    emit(
      VerifyOtpState.inputChanged(
        otp: state.otp,
        showErrorMessages: state.showErrorMessages,
        remainingTime: state.remainingTime,
        isResending: true,
      ),
    );

    final Either<Failure, RegistrationEntity> result = await _resendOtp(registrationToken: registrationToken);

    result.fold(
      (Failure failure) {
        emit(
          VerifyOtpState.inputChanged(
            otp: state.otp,
            showErrorMessages: state.showErrorMessages,
            remainingTime: state.remainingTime,
          ),
        );
      },
      (RegistrationEntity _) {
        emit(VerifyOtpState.inputChanged(otp: state.otp, showErrorMessages: state.showErrorMessages));
        startCountdown();
      },
    );
  }

  /// Verify OTP
  Future<void> verifyOtp({required String registrationToken}) async {
    // Check if form is valid before proceeding
    if (!state.formIsValid) {
      emit(
        VerifyOtpState.inputChanged(
          otp: state.otp,
          showErrorMessages: true,
          remainingTime: state.remainingTime,
          isResending: state.isResending,
        ),
      );
      return;
    }

    emit(state.loading);

    final Either<Failure, VerifyOtpEntity> result = await _verifyOtp(
      registrationToken: registrationToken,
      otp: state.otp,
    );

    emit(state.toResult(result));
  }

  @override
  Future<void> close() {
    _countdownTimer?.cancel();
    return super.close();
  }
}
