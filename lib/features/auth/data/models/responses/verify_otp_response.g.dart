// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_otp_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VerifyOtpResponseImpl _$$VerifyOtpResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$VerifyOtpResponseImpl(
      success: json['success'] as bool,
      message: json['message'] as String,
      passwordSetupToken: json['passwordSetupToken'] as String?,
      requiresPasswordSetup: json['requiresPasswordSetup'] as bool? ?? false,
      user: json['user'] == null
          ? null
          : UserModel.fromJson(json['user'] as Map<String, dynamic>),
      tokens: json['tokens'] == null
          ? null
          : AuthTokensModel.fromJson(json['tokens'] as Map<String, dynamic>),
      isProfileComplete: json['isProfileComplete'] as bool? ?? false,
      missingProfileItems: (json['missingProfileItems'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$$VerifyOtpResponseImplToJson(
        _$VerifyOtpResponseImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'passwordSetupToken': instance.passwordSetupToken,
      'requiresPasswordSetup': instance.requiresPasswordSetup,
      'user': instance.user,
      'tokens': instance.tokens,
      'isProfileComplete': instance.isProfileComplete,
      'missingProfileItems': instance.missingProfileItems,
    };
