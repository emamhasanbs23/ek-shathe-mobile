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
  ProfileRepositoryImpl({
    required ProfileApi api,
    required Dio uploadDio,
  })  : _api = api,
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
      final response = await guardApi(
        'ProfileRepository.getMe',
        _api.getMe,
      );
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

      await _uploadDio.put<void>(
        meta.uploadUrl,
        data: bytes,
        options: Options(
          headers: {
            Headers.contentTypeHeader: contentType,
            Headers.contentLengthHeader: bytes.length,
          },
          // No auth interceptor — this hits S3/MinIO/s3rver directly.
          receiveTimeout: const Duration(seconds: 60),
          sendTimeout: const Duration(seconds: 60),
        ),
      );

      final confirmed = await guardApi(
        'ProfileRepository.confirmAvatar',
        () => _api.confirmAvatar(
          ConfirmAvatarRequest(objectKey: meta.objectKey),
        ),
      );
      final data = confirmed.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }
}
