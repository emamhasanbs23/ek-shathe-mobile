// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_reset_code_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VerifyResetCodeResponse _$VerifyResetCodeResponseFromJson(
  Map<String, dynamic> json,
) => _VerifyResetCodeResponse(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : VerifyResetCodeData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$VerifyResetCodeResponseToJson(
  _VerifyResetCodeResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

_VerifyResetCodeData _$VerifyResetCodeDataFromJson(Map<String, dynamic> json) =>
    _VerifyResetCodeData(resetToken: json['resetToken'] as String);

Map<String, dynamic> _$VerifyResetCodeDataToJson(
  _VerifyResetCodeData instance,
) => <String, dynamic>{'resetToken': instance.resetToken};
