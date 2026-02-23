// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_customer_register_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NewCustomerRegisterRequestImpl _$$NewCustomerRegisterRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$NewCustomerRegisterRequestImpl(
      bvn: json['bvn'] as String,
      bvnVerificationToken: json['bvnVerificationToken'] as String?,
      email: json['email'] as String,
      phone: json['phone'] as String,
      password: json['password'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      middleName: json['middleName'] as String?,
      dateOfBirth: json['dateOfBirth'] as String,
      gender: json['gender'] as String,
      deviceId: json['deviceId'] as String,
      deviceName: json['deviceName'] as String,
      deviceType: json['deviceType'] as String,
      ipAddress: json['ipAddress'] as String?,
    );

Map<String, dynamic> _$$NewCustomerRegisterRequestImplToJson(
        _$NewCustomerRegisterRequestImpl instance) =>
    <String, dynamic>{
      'bvn': instance.bvn,
      'bvnVerificationToken': instance.bvnVerificationToken,
      'email': instance.email,
      'phone': instance.phone,
      'password': instance.password,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'middleName': instance.middleName,
      'dateOfBirth': instance.dateOfBirth,
      'gender': instance.gender,
      'deviceId': instance.deviceId,
      'deviceName': instance.deviceName,
      'deviceType': instance.deviceType,
      'ipAddress': instance.ipAddress,
    };
