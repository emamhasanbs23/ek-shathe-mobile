import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_dto.freezed.dart';
part 'profile_dto.g.dart';

@freezed
abstract class ProfileDto with _$ProfileDto {
  const factory ProfileDto({
    required int id,
    required String name,
    required String email,
    String? avatarUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ProfileDto;

  factory ProfileDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileDtoFromJson(json);
}

@freezed
abstract class AvatarUploadUrlDto with _$AvatarUploadUrlDto {
  const factory AvatarUploadUrlDto({
    required String uploadUrl,
    required String objectKey,
    required String publicUrl,
    required int expiresIn,
  }) = _AvatarUploadUrlDto;

  factory AvatarUploadUrlDto.fromJson(Map<String, dynamic> json) =>
      _$AvatarUploadUrlDtoFromJson(json);
}

@freezed
abstract class UpdateProfileRequest with _$UpdateProfileRequest {
  const factory UpdateProfileRequest({required String name}) =
      _UpdateProfileRequest;

  factory UpdateProfileRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateProfileRequestFromJson(json);
}

@freezed
abstract class AvatarUploadUrlRequest with _$AvatarUploadUrlRequest {
  const factory AvatarUploadUrlRequest({required String contentType}) =
      _AvatarUploadUrlRequest;

  factory AvatarUploadUrlRequest.fromJson(Map<String, dynamic> json) =>
      _$AvatarUploadUrlRequestFromJson(json);
}

@freezed
abstract class ConfirmAvatarRequest with _$ConfirmAvatarRequest {
  const factory ConfirmAvatarRequest({required String objectKey}) =
      _ConfirmAvatarRequest;

  factory ConfirmAvatarRequest.fromJson(Map<String, dynamic> json) =>
      _$ConfirmAvatarRequestFromJson(json);
}
