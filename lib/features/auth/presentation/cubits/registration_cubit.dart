import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/utils/input_validators.dart';
import '../../domain/entities/entities.dart';
import '../../domain/usecases/usecases.dart';

part 'registration_cubit.freezed.dart';
part 'registration_state.dart';

class RegistrationCubit extends Cubit<RegistrationState> {
  RegistrationCubit({
    required RegisterNewCustomer registerNewCustomer,
    required RegisterExistingCustomer registerExistingCustomer,
    required ResendOtp resendOtp,
  })  : _registerNewCustomer = registerNewCustomer,
        _registerExistingCustomer = registerExistingCustomer,
        _resendOtp = resendOtp,
        super(const RegistrationState.initial());

  final RegisterNewCustomer _registerNewCustomer;
  final RegisterExistingCustomer _registerExistingCustomer;
  final ResendOtp _resendOtp;

  /// Called when any input field changes
  void inputChanged({
    String? firstName,
    String? middleName,
    String? lastName,
    String? email,
    String? password,
    String? confirmPassword,
    String? phone,
    String? bvn,
    String? dateOfBirth,
    String? gender,
    bool? agreedToTerms,
  }) {
    emit(
      RegistrationState.inputChanged(
        firstName: firstName ?? state.firstName,
        middleName: middleName ?? state.middleName,
        lastName: lastName ?? state.lastName,
        email: email ?? state.email,
        password: password ?? state.password,
        confirmPassword: confirmPassword ?? state.confirmPassword,
        phone: phone ?? state.phone,
        bvn: bvn ?? state.bvn,
        dateOfBirth: dateOfBirth ?? state.dateOfBirth,
        gender: gender ?? state.gender,
        agreedToTerms: agreedToTerms ?? state.agreedToTerms,
        showErrorMessages: state.showErrorMessages,
      ),
    );
  }

  /// Reset to initial state
  void reset() {
    emit(const RegistrationState.initial());
  }

  /// Submit registration for new customer
  Future<void> registerNewCustomer({
    required String deviceId,
    required String deviceName,
    required String deviceType,
    String? bvnVerificationToken,
    String? ipAddress,
  }) async {
    // Check if form is valid before proceeding
    if (!state.formIsValid) {
      emit(
        RegistrationState.inputChanged(
          firstName: state.firstName,
          middleName: state.middleName,
          lastName: state.lastName,
          email: state.email,
          password: state.password,
          confirmPassword: state.confirmPassword,
          phone: state.phone,
          bvn: state.bvn,
          dateOfBirth: state.dateOfBirth,
          gender: state.gender,
          agreedToTerms: state.agreedToTerms,
          showErrorMessages: true,
        ),
      );
      return;
    }

    emit(state.loading);

    final RegisterNewCustomerParams params = RegisterNewCustomerParams(
      bvn: state.bvn,
      bvnVerificationToken: bvnVerificationToken,
      email: state.email,
      phone: state.phone,
      password: state.password,
      firstName: state.firstName,
      lastName: state.lastName,
      middleName: state.middleName.isNotEmpty ? state.middleName : null,
      dateOfBirth: state.dateOfBirth,
      gender: state.gender,
      deviceId: deviceId,
      deviceName: deviceName,
      deviceType: deviceType,
      ipAddress: ipAddress,
    );

    final Either<Failure, RegistrationEntity> result =
        await _registerNewCustomer(params);

    emit(state.toResult(result));
  }

  /// Submit registration for existing customer
  Future<void> registerExistingCustomer({
    required String customerId,
    required String deviceId,
    required String deviceName,
    required String deviceType,
    String? ipAddress,
  }) async {
    if (state.bvn.isEmpty) {
      emit(
        RegistrationState.inputChanged(
          firstName: state.firstName,
          middleName: state.middleName,
          lastName: state.lastName,
          email: state.email,
          password: state.password,
          confirmPassword: state.confirmPassword,
          phone: state.phone,
          bvn: state.bvn,
          dateOfBirth: state.dateOfBirth,
          gender: state.gender,
          agreedToTerms: state.agreedToTerms,
          showErrorMessages: true,
        ),
      );
      return;
    }

    emit(state.loading);

    final RegisterExistingCustomerParams params = RegisterExistingCustomerParams(
      bvn: state.bvn,
      customerId: customerId,
      deviceId: deviceId,
      deviceName: deviceName,
      deviceType: deviceType,
      ipAddress: ipAddress,
    );

    final Either<Failure, RegistrationEntity> result =
        await _registerExistingCustomer(params);

    emit(state.toResult(result));
  }

  /// Resend OTP
  Future<void> resendOtp({required String registrationToken}) async {
    emit(state.loading);

    final Either<Failure, RegistrationEntity> result =
        await _resendOtp(registrationToken: registrationToken);

    emit(state.toResult(result));
  }
}
