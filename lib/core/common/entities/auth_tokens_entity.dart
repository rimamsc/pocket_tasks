import 'package:equatable/equatable.dart';

/// Authentication tokens entity.
class AuthTokensEntity extends Equatable {
  const AuthTokensEntity({required this.accessToken, required this.refreshToken, this.expiresIn = 900});

  final String accessToken;
  final String refreshToken;
  final int expiresIn;

  AuthTokensEntity copyWith({String? accessToken, String? refreshToken, int? expiresIn}) {
    return AuthTokensEntity(
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      expiresIn: expiresIn ?? this.expiresIn,
    );
  }

  @override
  List<Object?> get props => <Object?>[accessToken, refreshToken, expiresIn];
}
