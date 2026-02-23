import 'package:equatable/equatable.dart';

import '../../../../core/common/entities/auth_tokens_entity.dart';
import '../../../../core/common/entities/user_entity.dart';

/// Login response entity.
/// Handles both successful login and 2FA required cases.
class LoginEntity extends Equatable {
  const LoginEntity({
    this.user,
    this.tokens,
    this.message,
    this.requires2FA = false,
    this.twoFactorToken,
  });

  /// User data (null if 2FA is required).
  final UserEntity? user;

  /// Auth tokens (null if 2FA is required).
  final AuthTokensEntity? tokens;

  /// Response message.
  final String? message;

  /// Whether 2FA verification is required.
  final bool requires2FA;

  /// Temporary token for 2FA verification (only present when requires2FA is true).
  final String? twoFactorToken;

  /// Whether the login was successful (user and tokens present).
  bool get isSuccess => user != null && tokens != null && !requires2FA;

  @override
  List<Object?> get props => <Object?>[
        user,
        tokens,
        message,
        requires2FA,
        twoFactorToken,
      ];
}
