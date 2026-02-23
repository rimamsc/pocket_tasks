// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_bvn_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CustomerPreviewImpl _$$CustomerPreviewImplFromJson(
        Map<String, dynamic> json) =>
    _$CustomerPreviewImpl(
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      email: json['email'] as String,
    );

Map<String, dynamic> _$$CustomerPreviewImplToJson(
        _$CustomerPreviewImpl instance) =>
    <String, dynamic>{
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
    };

_$VerifiedBvnDataImpl _$$VerifiedBvnDataImplFromJson(
        Map<String, dynamic> json) =>
    _$VerifiedBvnDataImpl(
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      middleName: json['middleName'] as String?,
      dateOfBirth: json['dateOfBirth'] as String?,
      phone: json['phone'] as String?,
      gender: json['gender'] as String?,
    );

Map<String, dynamic> _$$VerifiedBvnDataImplToJson(
        _$VerifiedBvnDataImpl instance) =>
    <String, dynamic>{
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'middleName': instance.middleName,
      'dateOfBirth': instance.dateOfBirth,
      'phone': instance.phone,
      'gender': instance.gender,
    };

_$VerifyBvnResponseImpl _$$VerifyBvnResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$VerifyBvnResponseImpl(
      success: json['success'] as bool,
      isExistingCustomer: json['isExistingCustomer'] as bool,
      message: json['message'] as String,
      customerPreview: json['customerPreview'] == null
          ? null
          : CustomerPreview.fromJson(
              json['customerPreview'] as Map<String, dynamic>),
      bvnVerificationToken: json['bvnVerificationToken'] as String?,
      verifiedData: json['verifiedData'] == null
          ? null
          : VerifiedBvnData.fromJson(
              json['verifiedData'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$VerifyBvnResponseImplToJson(
        _$VerifyBvnResponseImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'isExistingCustomer': instance.isExistingCustomer,
      'message': instance.message,
      'customerPreview': instance.customerPreview,
      'bvnVerificationToken': instance.bvnVerificationToken,
      'verifiedData': instance.verifiedData,
    };
