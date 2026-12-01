import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/logger/app_logger.dart';
import 'package:ek_shathe_mobile/core/network/api/settlement_api.dart';
import 'package:ek_shathe_mobile/core/network/network_guard.dart';
import 'package:ek_shathe_mobile/features/settlements/data/models/settlement_dto.dart';
import 'package:ek_shathe_mobile/features/settlements/domain/repositories/settlement_repository.dart';
import 'package:fpdart/fpdart.dart';

class SettlementRepositoryImpl implements SettlementRepository {
  SettlementRepositoryImpl({required SettlementApi api}) : _api = api;

  final SettlementApi _api;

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

  @override
  Future<Either<Failure, SettlementDto>> markPaid({
    required int tripId,
    required int settlementId,
  }) {
    return _run('SettlementRepository.markPaid', () async {
      final response = await guardApi(
        'SettlementRepository.markPaid',
        () => _api.markPaid(tripId, settlementId),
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
