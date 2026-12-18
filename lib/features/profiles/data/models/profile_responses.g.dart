// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_responses.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProfileResponse _$ProfileResponseFromJson(Map<String, dynamic> json) =>
    _ProfileResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ProfileDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProfileResponseToJson(_ProfileResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

_AvatarUploadUrlResponse _$AvatarUploadUrlResponseFromJson(
  Map<String, dynamic> json,
) => _AvatarUploadUrlResponse(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : AvatarUploadUrlDto.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AvatarUploadUrlResponseToJson(
  _AvatarUploadUrlResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};
