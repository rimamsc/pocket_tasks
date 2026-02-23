import 'package:equatable/equatable.dart';

import '../../../../core/common/entities/auth_tokens_entity.dart';
import '../../../../core/common/entities/user_entity.dart';

/// Verify OTP response entity.
class VerifyOtpEntity extends Equatable {
  const VerifyOtpEntity({
    required this.success,
    required this.message,
    this.passwordSetupToken,
    this.requiresPasswordSetup = false,
    this.user,
    this.tokens,
    this.isProfileComplete = false,
    this.missingProfileItems = const <String>[],
  });

  final bool success;
  final String message;
  final String? passwordSetupToken;
  final bool requiresPasswordSetup;
  final UserEntity? user;
  final AuthTokensEntity? tokens;
  final bool isProfileComplete;
  final List<String> missingProfileItems;

  @override
  List<Object?> get props => <Object?>[
    success,
    message,
    passwordSetupToken,
    requiresPasswordSetup,
    user,
    tokens,
    isProfileComplete,
    missingProfileItems,
  ];
}
