import 'dart:typed_data';

import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/features/settlements/data/models/settlement_dto.dart';
import 'package:fpdart/fpdart.dart';

abstract class SettlementRepository {
  Future<Either<Failure, SettlementSnapshotDto?>> getSettlement(int tripId);

  Future<Either<Failure, SettlementSnapshotDto>> generateSettlement(int tripId);

  Future<Either<Failure, SettlementDto>> markPaid({
    required int tripId,
    required int settlementId,
    String? proofObjectKey,
  });

  /// Uploads a payment proof image and returns the object key for mark-paid.
  Future<Either<Failure, String>> uploadProof({
    required int tripId,
    required int settlementId,
    required Uint8List bytes,
    required String contentType,
  });

  Future<Either<Failure, SettlementDto>> confirmPayment({
    required int tripId,
    required int settlementId,
  });
}
