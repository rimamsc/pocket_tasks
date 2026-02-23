// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'existing_customer_register_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ExistingCustomerRegisterRequestImpl
    _$$ExistingCustomerRegisterRequestImplFromJson(Map<String, dynamic> json) =>
        _$ExistingCustomerRegisterRequestImpl(
          bvn: json['bvn'] as String,
          customerId: json['customerId'] as String,
          deviceId: json['deviceId'] as String,
          deviceName: json['deviceName'] as String,
          deviceType: json['deviceType'] as String,
        );

Map<String, dynamic> _$$ExistingCustomerRegisterRequestImplToJson(
        _$ExistingCustomerRegisterRequestImpl instance) =>
    <String, dynamic>{
      'bvn': instance.bvn,
      'customerId': instance.customerId,
      'deviceId': instance.deviceId,
      'deviceName': instance.deviceName,
      'deviceType': instance.deviceType,
    };
