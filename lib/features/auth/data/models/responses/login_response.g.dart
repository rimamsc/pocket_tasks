// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginResponseImpl _$$LoginResponseImplFromJson(Map<String, dynamic> json) =>
    _$LoginResponseImpl(
      user: json['user'] == null
          ? null
          : UserModel.fromJson(json['user'] as Map<String, dynamic>),
      tokens: json['tokens'] == null
          ? null
          : AuthTokensModel.fromJson(json['tokens'] as Map<String, dynamic>),
      message: json['message'] as String?,
      requires2FA: json['requires2FA'] as bool? ?? false,
      twoFactorToken: json['twoFactorToken'] as String?,
    );

Map<String, dynamic> _$$LoginResponseImplToJson(_$LoginResponseImpl instance) =>
    <String, dynamic>{
      'user': instance.user,
      'tokens': instance.tokens,
      'message': instance.message,
      'requires2FA': instance.requires2FA,
      'twoFactorToken': instance.twoFactorToken,
    };

_$Verify2FAResponseImpl _$$Verify2FAResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$Verify2FAResponseImpl(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      tokens: AuthTokensModel.fromJson(json['tokens'] as Map<String, dynamic>),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$$Verify2FAResponseImplToJson(
        _$Verify2FAResponseImpl instance) =>
    <String, dynamic>{
      'user': instance.user,
      'tokens': instance.tokens,
      'message': instance.message,
    };
