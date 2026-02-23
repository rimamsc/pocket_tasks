import 'package:equatable/equatable.dart';

/// Registration response entity.
/// Also used for resend-otp which may not return registrationToken.
class RegistrationEntity extends Equatable {
  const RegistrationEntity({
    required this.success,
    required this.message,
    required this.emailMasked,
    this.registrationToken,
  });

  final bool success;
  final String message;
  final String emailMasked;
  final String? registrationToken;

  @override
  List<Object?> get props => <Object?>[success, message, emailMasked, registrationToken];
}
