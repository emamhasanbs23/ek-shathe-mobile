import 'package:ek_shathe_mobile/core/network/api/api_envelope.dart';
import 'package:ek_shathe_mobile/features/settlements/data/models/settlement_dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'settlement_responses.freezed.dart';
part 'settlement_responses.g.dart';

@freezed
abstract class SettlementSnapshotResponse
    with _$SettlementSnapshotResponse
    implements ApiResponse {
  const factory SettlementSnapshotResponse({
    bool? success,
    String? message,
    SettlementSnapshotDto? data,
  }) = _SettlementSnapshotResponse;

  factory SettlementSnapshotResponse.fromJson(Map<String, dynamic> json) =>
      _$SettlementSnapshotResponseFromJson(json);
}

@freezed
abstract class SettlementResponse
    with _$SettlementResponse
    implements ApiResponse {
  const factory SettlementResponse({
    bool? success,
    String? message,
    SettlementDto? data,
  }) = _SettlementResponse;

  factory SettlementResponse.fromJson(Map<String, dynamic> json) =>
      _$SettlementResponseFromJson(json);
}

@freezed
abstract class ProofUploadUrlResponse
    with _$ProofUploadUrlResponse
    implements ApiResponse {
  const factory ProofUploadUrlResponse({
    bool? success,
    String? message,
    ProofUploadUrlDto? data,
  }) = _ProofUploadUrlResponse;

  factory ProofUploadUrlResponse.fromJson(Map<String, dynamic> json) =>
      _$ProofUploadUrlResponseFromJson(json);
}
