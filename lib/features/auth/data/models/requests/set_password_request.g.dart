// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_password_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SetPasswordRequestImpl _$$SetPasswordRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$SetPasswordRequestImpl(
      passwordSetupToken: json['passwordSetupToken'] as String,
      password: json['password'] as String,
      deviceId: json['deviceId'] as String,
      deviceName: json['deviceName'] as String,
      deviceType: json['deviceType'] as String,
    );

Map<String, dynamic> _$$SetPasswordRequestImplToJson(
        _$SetPasswordRequestImpl instance) =>
    <String, dynamic>{
      'passwordSetupToken': instance.passwordSetupToken,
      'password': instance.password,
      'deviceId': instance.deviceId,
      'deviceName': instance.deviceName,
      'deviceType': instance.deviceType,
    };
