import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:ek_shathe_mobile/core/network/api/profile_api.dart';
import 'package:ek_shathe_mobile/core/network/dio_client.dart';
import 'package:ek_shathe_mobile/features/profiles/data/models/profile_dto.dart';
import 'package:ek_shathe_mobile/features/profiles/data/repositories/profile_repository_impl.dart';
import 'package:ek_shathe_mobile/features/profiles/domain/repositories/profile_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'profile_providers.g.dart';

@Riverpod(keepAlive: true)
ProfileApi profileApi(Ref ref) => ProfileApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
Dio avatarUploadDio(Ref ref) => Dio(
      BaseOptions(
        // Same as main Dio — free ngrok otherwise returns an HTML interstitial.
        headers: const {'ngrok-skip-browser-warning': 'true'},
      ),
    );

@Riverpod(keepAlive: true)
ProfileRepository profileRepository(Ref ref) {
  return ProfileRepositoryImpl(
    api: ref.watch(profileApiProvider),
    uploadDio: ref.watch(avatarUploadDioProvider),
  );
}

@riverpod
Future<ProfileDto> myProfile(Ref ref) async {
  final result = await ref.watch(profileRepositoryProvider).getMe();
  return switch (result) {
    Left(:final value) => throw value,
    Right(:final value) => value,
  };
}

@riverpod
Future<ProfileDto> userProfile(Ref ref, int userId) async {
  final result = await ref.watch(profileRepositoryProvider).getById(userId);
  return switch (result) {
    Left(:final value) => throw value,
    Right(:final value) => value,
  };
}

@riverpod
class ProfileActionController extends _$ProfileActionController {
  @override
  AsyncValue<String?> build() => const AsyncData(null);

  Future<ProfileDto?> updateName(String name) async {
    state = const AsyncLoading();
    final result =
        await ref.read(profileRepositoryProvider).updateName(name);
    switch (result) {
      case Left(:final value):
        state = AsyncError(value, StackTrace.current);
        return null;
      case Right(:final value):
        ref.invalidate(myProfileProvider);
        ref.invalidate(userProfileProvider(value.id));
        state = const AsyncData(null);
        return value;
    }
  }

  Future<ProfileDto?> uploadAvatar({
    required Uint8List bytes,
    required String contentType,
  }) async {
    state = const AsyncLoading();
    final result = await ref.read(profileRepositoryProvider).uploadAvatar(
          bytes: bytes,
          contentType: contentType,
        );
    switch (result) {
      case Left(:final value):
        state = AsyncError(value, StackTrace.current);
        return null;
      case Right(:final value):
        ref.invalidate(myProfileProvider);
        ref.invalidate(userProfileProvider(value.id));
        state = const AsyncData(null);
        return value;
    }
  }
}
