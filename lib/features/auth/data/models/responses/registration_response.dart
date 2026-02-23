// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'registration_response.freezed.dart';
part 'registration_response.g.dart';

/// Response model for registration initiation.
/// Also used for resend-otp which may not return registrationToken.
@freezed
sealed class RegistrationResponse with _$RegistrationResponse {
  const factory RegistrationResponse({
    required bool success,
    required String message,
    required String emailMasked,
    String? registrationToken,
  }) = _RegistrationResponse;

  factory RegistrationResponse.fromJson(Map<String, dynamic> json) => _$RegistrationResponseFromJson(json);
}
