// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProfileDto _$ProfileDtoFromJson(Map<String, dynamic> json) => _ProfileDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  email: json['email'] as String,
  avatarUrl: json['avatarUrl'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$ProfileDtoToJson(_ProfileDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'avatarUrl': instance.avatarUrl,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_AvatarUploadUrlDto _$AvatarUploadUrlDtoFromJson(Map<String, dynamic> json) =>
    _AvatarUploadUrlDto(
      uploadUrl: json['uploadUrl'] as String,
      objectKey: json['objectKey'] as String,
      publicUrl: json['publicUrl'] as String,
      expiresIn: (json['expiresIn'] as num).toInt(),
    );

Map<String, dynamic> _$AvatarUploadUrlDtoToJson(_AvatarUploadUrlDto instance) =>
    <String, dynamic>{
      'uploadUrl': instance.uploadUrl,
      'objectKey': instance.objectKey,
      'publicUrl': instance.publicUrl,
      'expiresIn': instance.expiresIn,
    };

_UpdateProfileRequest _$UpdateProfileRequestFromJson(
  Map<String, dynamic> json,
) => _UpdateProfileRequest(name: json['name'] as String);

Map<String, dynamic> _$UpdateProfileRequestToJson(
  _UpdateProfileRequest instance,
) => <String, dynamic>{'name': instance.name};

_AvatarUploadUrlRequest _$AvatarUploadUrlRequestFromJson(
  Map<String, dynamic> json,
) => _AvatarUploadUrlRequest(contentType: json['contentType'] as String);

Map<String, dynamic> _$AvatarUploadUrlRequestToJson(
  _AvatarUploadUrlRequest instance,
) => <String, dynamic>{'contentType': instance.contentType};

_ConfirmAvatarRequest _$ConfirmAvatarRequestFromJson(
  Map<String, dynamic> json,
) => _ConfirmAvatarRequest(objectKey: json['objectKey'] as String);

Map<String, dynamic> _$ConfirmAvatarRequestToJson(
  _ConfirmAvatarRequest instance,
) => <String, dynamic>{'objectKey': instance.objectKey};
