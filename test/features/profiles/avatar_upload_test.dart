import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/network/api/profile_api.dart';
import 'package:ek_shathe_mobile/features/profiles/data/models/profile_dto.dart';
import 'package:ek_shathe_mobile/features/profiles/data/models/profile_responses.dart';
import 'package:ek_shathe_mobile/features/profiles/data/repositories/profile_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockApi extends Mock implements ProfileApi {}

class _MockDio extends Mock implements Dio {}

const _url = 'https://tunnel.example/api/v1/profiles/me/avatar/upload?sig=x';

DioException _dropped() => DioException(
  requestOptions: RequestOptions(path: _url),
  type: DioExceptionType.connectionError,
  message: 'Connection closed before full header was received',
);

void main() {
  late _MockApi api;
  late _MockDio dio;
  late ProfileRepositoryImpl repo;
  final bytes = Uint8List.fromList(List.filled(64, 1));

  setUpAll(() {
    registerFallbackValue(const AvatarUploadUrlRequest(contentType: ''));
    registerFallbackValue(const ConfirmAvatarRequest(objectKey: ''));
    registerFallbackValue(Options());
  });

  setUp(() {
    api = _MockApi();
    dio = _MockDio();
    repo = ProfileRepositoryImpl(api: api, uploadDio: dio);
    when(() => api.createAvatarUploadUrl(any())).thenAnswer(
      (_) async => const AvatarUploadUrlResponse(
        success: true,
        data: AvatarUploadUrlDto(
          uploadUrl: _url,
          objectKey: 'avatars/50/a.jpg',
          publicUrl: 'https://tunnel.example/media/avatars/50/a.jpg',
          expiresIn: 300,
        ),
      ),
    );
    when(() => api.confirmAvatar(any())).thenAnswer(
      (_) async => const ProfileResponse(
        success: true,
        data: ProfileDto(id: 50, name: 'Messi', email: 'm@x.com'),
      ),
    );
  });

  Future<Response<void>> put() => dio.put<void>(
    _url,
    data: any(named: 'data'),
    options: any(named: 'options'),
  );

  test(
    'a dropped connection is retried once, then the upload succeeds',
    () async {
      var calls = 0;
      when(put).thenAnswer((_) async {
        calls++;
        if (calls == 1) throw _dropped();
        return Response(requestOptions: RequestOptions(path: _url));
      });

      final result = await repo.uploadAvatar(
        bytes: bytes,
        contentType: 'image/jpeg',
      );

      expect(result.isRight(), isTrue);
      expect(calls, 2);
      final options =
          verify(
                () => dio.put<void>(
                  _url,
                  data: any(named: 'data'),
                  options: captureAny(named: 'options'),
                ),
              ).captured.last
              as Options;
      expect(options.persistentConnection, isFalse);
      verify(() => api.confirmAvatar(any())).called(1);
    },
  );

  test('two dropped connections give a no-connection failure', () async {
    when(put).thenThrow(_dropped());

    final result = await repo.uploadAvatar(
      bytes: bytes,
      contentType: 'image/jpeg',
    );

    expect(result.getLeft().toNullable(), isA<NoConnectionFailure>());
    verify(put).called(2);
    verifyNever(() => api.confirmAvatar(any()));
  });
}
