// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registration_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RegistrationResponseImpl _$$RegistrationResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$RegistrationResponseImpl(
      success: json['success'] as bool,
      message: json['message'] as String,
      emailMasked: json['emailMasked'] as String,
      registrationToken: json['registrationToken'] as String?,
    );

Map<String, dynamic> _$$RegistrationResponseImplToJson(
        _$RegistrationResponseImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'emailMasked': instance.emailMasked,
      'registrationToken': instance.registrationToken,
    };
