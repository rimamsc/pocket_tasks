// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/common/entities/auth_tokens_entity.dart';

part 'auth_tokens_model.freezed.dart';
part 'auth_tokens_model.g.dart';

/// Authentication tokens data transfer object.
@freezed
sealed class AuthTokensModel with _$AuthTokensModel {
  const factory AuthTokensModel({
    required String accessToken,
    required String refreshToken,
    @Default(900) int expiresIn,
  }) = _AuthTokensModel;
  const AuthTokensModel._();

  factory AuthTokensModel.fromJson(Map<String, dynamic> json) => _$AuthTokensModelFromJson(json);

  /// Converts to domain entity.
  AuthTokensEntity toEntity() =>
      AuthTokensEntity(accessToken: accessToken, refreshToken: refreshToken, expiresIn: expiresIn);

  /// Creates from domain entity.
  static AuthTokensModel fromEntity(AuthTokensEntity entity) =>
      AuthTokensModel(accessToken: entity.accessToken, refreshToken: entity.refreshToken, expiresIn: entity.expiresIn);
}
