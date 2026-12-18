import 'package:dio/dio.dart';
import 'package:ek_shathe_mobile/features/profiles/data/models/profile_dto.dart';
import 'package:ek_shathe_mobile/features/profiles/data/models/profile_responses.dart';
import 'package:retrofit/retrofit.dart';

part 'profile_api.g.dart';

@RestApi()
abstract class ProfileApi {
  factory ProfileApi(Dio dio, {String baseUrl}) = _ProfileApi;

  @GET('/api/v1/profiles/me')
  Future<ProfileResponse> getMe({CancelToken? cancelToken});

  @PATCH('/api/v1/profiles/me')
  Future<ProfileResponse> updateMe(
    @Body() UpdateProfileRequest request, {
    CancelToken? cancelToken,
  });

  @POST('/api/v1/profiles/me/avatar/upload-url')
  Future<AvatarUploadUrlResponse> createAvatarUploadUrl(
    @Body() AvatarUploadUrlRequest request, {
    CancelToken? cancelToken,
  });

  @POST('/api/v1/profiles/me/avatar/confirm')
  Future<ProfileResponse> confirmAvatar(
    @Body() ConfirmAvatarRequest request, {
    CancelToken? cancelToken,
  });

  @GET('/api/v1/profiles/{userId}')
  Future<ProfileResponse> getById(
    @Path('userId') int userId, {
    CancelToken? cancelToken,
  });
}
