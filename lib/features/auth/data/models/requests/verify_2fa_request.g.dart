// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_2fa_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$Verify2FARequestImpl _$$Verify2FARequestImplFromJson(
        Map<String, dynamic> json) =>
    _$Verify2FARequestImpl(
      twoFactorToken: json['twoFactorToken'] as String,
      twoFactorCode: json['twoFactorCode'] as String,
      ipAddress: json['ipAddress'] as String?,
    );

Map<String, dynamic> _$$Verify2FARequestImplToJson(
        _$Verify2FARequestImpl instance) =>
    <String, dynamic>{
      'twoFactorToken': instance.twoFactorToken,
      'twoFactorCode': instance.twoFactorCode,
      'ipAddress': instance.ipAddress,
    };
