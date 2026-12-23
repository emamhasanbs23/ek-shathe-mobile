import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/logger/app_logger.dart';
import 'package:ek_shathe_mobile/core/network/api/profile_api.dart';
import 'package:ek_shathe_mobile/core/network/network_guard.dart';
import 'package:ek_shathe_mobile/features/profiles/data/models/profile_dto.dart';
import 'package:ek_shathe_mobile/features/profiles/domain/repositories/profile_repository.dart';
import 'package:fpdart/fpdart.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl({required ProfileApi api, required Dio uploadDio})
    : _api = api,
      _uploadDio = uploadDio;

  final ProfileApi _api;
  final Dio _uploadDio;

  Future<Either<Failure, T>> _run<T>(
    String tag,
    Future<T> Function() action,
  ) async {
    try {
      return Right(await action());
    } on Failure catch (failure) {
      AppLogger.w('$tag rejected: ${failure.message}');
      return Left(failure);
    } on Object catch (error, stackTrace) {
      AppLogger.e(tag, error: error, stackTrace: stackTrace);
      return const Left(UnexpectedFailure());
    }
  }

  @override
  Future<Either<Failure, ProfileDto>> getMe() {
    return _run('ProfileRepository.getMe', () async {
      final response = await guardApi('ProfileRepository.getMe', _api.getMe);
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  @override
  Future<Either<Failure, ProfileDto>> getById(int userId) {
    return _run('ProfileRepository.getById', () async {
      final response = await guardApi(
        'ProfileRepository.getById',
        () => _api.getById(userId),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  @override
  Future<Either<Failure, ProfileDto>> updateName(String name) {
    return _run('ProfileRepository.updateName', () async {
      final response = await guardApi(
        'ProfileRepository.updateName',
        () => _api.updateMe(UpdateProfileRequest(name: name)),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  /// PUTs the image bytes to the signed [url] (S3, or the API behind ngrok).
  ///
  /// Uses a fresh connection: a pooled one can already have been closed by
  /// the tunnel or proxy, which fails with "Connection closed before full
  /// header was received" before the server ever sees the request. If the
  /// connection still drops, it tries once more: the signed URL is valid for
  /// a few minutes and PUT to the same object key is idempotent.
  Future<void> _putAvatar(
    String url,
    Uint8List bytes,
    String contentType,
  ) async {
    Future<void> attempt() => _uploadDio.put<void>(
      url,
      data: bytes,
      options: Options(
        headers: {
          Headers.contentTypeHeader: contentType,
          Headers.contentLengthHeader: bytes.length,
        },
        persistentConnection: false,
        // No auth interceptor — this hits S3/MinIO/s3rver directly.
        receiveTimeout: const Duration(seconds: 60),
        sendTimeout: const Duration(seconds: 60),
      ),
    );

    try {
      await attempt();
    } on DioException catch (error) {
      if (error.type != DioExceptionType.connectionError) rethrow;
      AppLogger.w('Avatar upload connection dropped, retrying once');
      await attempt();
    }
  }

  @override
  Future<Either<Failure, ProfileDto>> uploadAvatar({
    required Uint8List bytes,
    required String contentType,
  }) {
    return _run('ProfileRepository.uploadAvatar', () async {
      final uploadMeta = await guardApi(
        'ProfileRepository.createAvatarUploadUrl',
        () => _api.createAvatarUploadUrl(
          AvatarUploadUrlRequest(contentType: contentType),
        ),
      );
      final meta = uploadMeta.data;
      if (meta == null) throw const UnexpectedFailure();

      await guard(
        'ProfileRepository.putAvatar',
        () => _putAvatar(meta.uploadUrl, bytes, contentType),
      );

      final confirmed = await guardApi(
        'ProfileRepository.confirmAvatar',
        () =>
            _api.confirmAvatar(ConfirmAvatarRequest(objectKey: meta.objectKey)),
      );
      final data = confirmed.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }
}
