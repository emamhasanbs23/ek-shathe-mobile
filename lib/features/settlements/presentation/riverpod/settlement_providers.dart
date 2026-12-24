import 'dart:typed_data';

import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/network/api/settlement_api.dart';
import 'package:ek_shathe_mobile/core/network/dio_client.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/riverpod/expense_providers.dart';
import 'package:ek_shathe_mobile/features/settlements/data/models/settlement_dto.dart';
import 'package:ek_shathe_mobile/features/settlements/data/repositories/settlement_repository_impl.dart';
import 'package:ek_shathe_mobile/features/settlements/domain/repositories/settlement_repository.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settlement_providers.g.dart';

@Riverpod(keepAlive: true)
SettlementApi settlementApi(Ref ref) => SettlementApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
SettlementRepository settlementRepository(Ref ref) {
  return SettlementRepositoryImpl(
    api: ref.watch(settlementApiProvider),
    uploadDio: ref.watch(receiptUploadDioProvider),
  );
}

@riverpod
Future<SettlementSnapshotDto?> tripSettlement(Ref ref, int tripId) async {
  final result = await ref
      .watch(settlementRepositoryProvider)
      .getSettlement(tripId);
  return switch (result) {
    Left(:final value) => throw value,
    Right(:final value) => value,
  };
}

@riverpod
class SettlementActionController extends _$SettlementActionController {
  @override
  AsyncValue<String?> build() => const AsyncData(null);

  void _invalidate(int tripId) {
    ref.invalidate(tripSettlementProvider(tripId));
    ref.invalidate(tripBalancesProvider(tripId));
    ref.invalidate(tripExpensesProvider(tripId));
    ref.invalidate(tripDetailProvider(tripId));
  }

  Future<SettlementSnapshotDto?> generate(int tripId) async {
    state = const AsyncLoading();
    final result = await ref
        .read(settlementRepositoryProvider)
        .generateSettlement(tripId);
    switch (result) {
      case Left(:final value):
        state = AsyncError(value, StackTrace.current);
        return null;
      case Right(:final value):
        _invalidate(tripId);
        state = const AsyncData('generated');
        return value;
    }
  }

  Future<bool> markPaid({
    required int tripId,
    required int settlementId,
    Uint8List? proofBytes,
    String? proofContentType,
  }) async {
    state = const AsyncLoading();
    String? proofObjectKey;
    if (proofBytes != null && proofContentType != null) {
      final uploaded = await ref
          .read(settlementRepositoryProvider)
          .uploadProof(
            tripId: tripId,
            settlementId: settlementId,
            bytes: proofBytes,
            contentType: proofContentType,
          );
      switch (uploaded) {
        case Left(:final value):
          state = AsyncError(value, StackTrace.current);
          return false;
        case Right(:final value):
          proofObjectKey = value;
      }
    }
    final result = await ref
        .read(settlementRepositoryProvider)
        .markPaid(
          tripId: tripId,
          settlementId: settlementId,
          proofObjectKey: proofObjectKey,
        );
    return switch (result) {
      Left(:final value) => _fail(value),
      Right() => _ok(tripId),
    };
  }

  Future<bool> confirm({required int tripId, required int settlementId}) async {
    state = const AsyncLoading();
    final result = await ref
        .read(settlementRepositoryProvider)
        .confirmPayment(tripId: tripId, settlementId: settlementId);
    return switch (result) {
      Left(:final value) => _fail(value),
      Right() => _ok(tripId),
    };
  }

  bool _fail(Failure failure) {
    state = AsyncError(failure, StackTrace.current);
    return false;
  }

  bool _ok(int tripId) {
    _invalidate(tripId);
    state = const AsyncData('ok');
    return true;
  }
}
