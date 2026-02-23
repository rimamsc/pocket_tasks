// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_reset_code_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VerifyResetCodeRequestImpl _$$VerifyResetCodeRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$VerifyResetCodeRequestImpl(
      email: json['email'] as String,
      code: json['code'] as String,
    );

Map<String, dynamic> _$$VerifyResetCodeRequestImplToJson(
        _$VerifyResetCodeRequestImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'code': instance.code,
    };
