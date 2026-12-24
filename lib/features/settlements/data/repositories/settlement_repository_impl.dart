import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/logger/app_logger.dart';
import 'package:ek_shathe_mobile/core/network/api/settlement_api.dart';
import 'package:ek_shathe_mobile/core/network/network_guard.dart';
import 'package:ek_shathe_mobile/features/settlements/data/models/settlement_dto.dart';
import 'package:ek_shathe_mobile/features/settlements/domain/repositories/settlement_repository.dart';
import 'package:fpdart/fpdart.dart';

class SettlementRepositoryImpl implements SettlementRepository {
  SettlementRepositoryImpl({required SettlementApi api, required Dio uploadDio})
    : _api = api,
      _uploadDio = uploadDio;

  final SettlementApi _api;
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
  Future<Either<Failure, SettlementSnapshotDto?>> getSettlement(int tripId) {
    return _run('SettlementRepository.getSettlement', () async {
      final response = await guardApi(
        'SettlementRepository.getSettlement',
        () => _api.getSettlement(tripId),
      );
      return response.data;
    });
  }

  @override
  Future<Either<Failure, SettlementSnapshotDto>> generateSettlement(
    int tripId,
  ) {
    return _run('SettlementRepository.generateSettlement', () async {
      final response = await guardApi(
        'SettlementRepository.generateSettlement',
        () => _api.generateSettlement(tripId),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  Future<void> _putProof(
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
        receiveTimeout: const Duration(seconds: 60),
        sendTimeout: const Duration(seconds: 60),
      ),
    );

    try {
      await attempt();
    } on DioException catch (error) {
      if (error.type != DioExceptionType.connectionError) rethrow;
      AppLogger.w('Payment proof upload connection dropped, retrying once');
      await attempt();
    }
  }

  @override
  Future<Either<Failure, String>> uploadProof({
    required int tripId,
    required int settlementId,
    required Uint8List bytes,
    required String contentType,
  }) {
    return _run('SettlementRepository.uploadProof', () async {
      final uploadMeta = await guardApi(
        'SettlementRepository.createProofUploadUrl',
        () => _api.createProofUploadUrl(
          tripId,
          settlementId,
          ProofUploadUrlRequest(contentType: contentType),
        ),
      );
      final meta = uploadMeta.data;
      if (meta == null) throw const UnexpectedFailure();

      await guard(
        'SettlementRepository.putProof',
        () => _putProof(meta.uploadUrl, bytes, contentType),
      );
      return meta.objectKey;
    });
  }

  @override
  Future<Either<Failure, SettlementDto>> markPaid({
    required int tripId,
    required int settlementId,
    String? proofObjectKey,
  }) {
    return _run('SettlementRepository.markPaid', () async {
      final response = await guardApi(
        'SettlementRepository.markPaid',
        () => _api.markPaid(
          tripId,
          settlementId,
          MarkPaidRequest(proofObjectKey: proofObjectKey),
        ),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  @override
  Future<Either<Failure, SettlementDto>> confirmPayment({
    required int tripId,
    required int settlementId,
  }) {
    return _run('SettlementRepository.confirmPayment', () async {
      final response = await guardApi(
        'SettlementRepository.confirmPayment',
        () => _api.confirmPayment(tripId, settlementId),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }
}
