// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_email_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VerifyEmailResponse _$VerifyEmailResponseFromJson(Map<String, dynamic> json) =>
    _VerifyEmailResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : VerifyEmailData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VerifyEmailResponseToJson(
  _VerifyEmailResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

_VerifyEmailData _$VerifyEmailDataFromJson(Map<String, dynamic> json) =>
    _VerifyEmailData(
      user: AuthUserDto.fromJson(json['user'] as Map<String, dynamic>),
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
    );

Map<String, dynamic> _$VerifyEmailDataToJson(_VerifyEmailData instance) =>
    <String, dynamic>{
      'user': instance.user,
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
    };
