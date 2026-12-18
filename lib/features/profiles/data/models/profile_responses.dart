import 'package:ek_shathe_mobile/core/network/api/api_envelope.dart';
import 'package:ek_shathe_mobile/features/profiles/data/models/profile_dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_responses.freezed.dart';
part 'profile_responses.g.dart';

@freezed
abstract class ProfileResponse with _$ProfileResponse implements ApiResponse {
  const factory ProfileResponse({
    bool? success,
    String? message,
    ProfileDto? data,
  }) = _ProfileResponse;

  factory ProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseFromJson(json);
}

@freezed
abstract class AvatarUploadUrlResponse
    with _$AvatarUploadUrlResponse
    implements ApiResponse {
  const factory AvatarUploadUrlResponse({
    bool? success,
    String? message,
    AvatarUploadUrlDto? data,
  }) = _AvatarUploadUrlResponse;

  factory AvatarUploadUrlResponse.fromJson(Map<String, dynamic> json) =>
      _$AvatarUploadUrlResponseFromJson(json);
}
