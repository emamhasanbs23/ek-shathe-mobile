import 'package:ek_shathe_mobile/features/expenses/data/models/expense_dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'settlement_dto.freezed.dart';
part 'settlement_dto.g.dart';

@freezed
abstract class SettlementPaymentDto with _$SettlementPaymentDto {
  const factory SettlementPaymentDto({
    required int id,
    required int settlementId,
    required String amount,
    required String status,
    String? proofUrl,
    DateTime? markedPaidAt,
    DateTime? confirmedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _SettlementPaymentDto;

  factory SettlementPaymentDto.fromJson(Map<String, dynamic> json) =>
      _$SettlementPaymentDtoFromJson(json);
}

@freezed
abstract class SettlementDto with _$SettlementDto {
  const factory SettlementDto({
    required int id,
    required int snapshotId,
    required int tripId,
    required int fromUserId,
    required int toUserId,
    required String amount,
    SettlementPaymentDto? payment,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _SettlementDto;

  factory SettlementDto.fromJson(Map<String, dynamic> json) =>
      _$SettlementDtoFromJson(json);
}

@freezed
abstract class SettlementSnapshotDto with _$SettlementSnapshotDto {
  const factory SettlementSnapshotDto({
    required int id,
    required int tripId,
    required int generatedBy,
    required String status,
    @Default([]) List<BalanceDto> balances,
    required DateTime generatedAt,
    @Default([]) List<SettlementDto> settlements,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _SettlementSnapshotDto;

  factory SettlementSnapshotDto.fromJson(Map<String, dynamic> json) =>
      _$SettlementSnapshotDtoFromJson(json);
}

@freezed
abstract class ProofUploadUrlRequest with _$ProofUploadUrlRequest {
  const factory ProofUploadUrlRequest({required String contentType}) =
      _ProofUploadUrlRequest;

  factory ProofUploadUrlRequest.fromJson(Map<String, dynamic> json) =>
      _$ProofUploadUrlRequestFromJson(json);
}

@freezed
abstract class ProofUploadUrlDto with _$ProofUploadUrlDto {
  const factory ProofUploadUrlDto({
    required String uploadUrl,
    required String objectKey,
    required String publicUrl,
    required int expiresIn,
  }) = _ProofUploadUrlDto;

  factory ProofUploadUrlDto.fromJson(Map<String, dynamic> json) =>
      _$ProofUploadUrlDtoFromJson(json);
}

@freezed
abstract class MarkPaidRequest with _$MarkPaidRequest {
  const factory MarkPaidRequest({String? proofObjectKey}) = _MarkPaidRequest;

  factory MarkPaidRequest.fromJson(Map<String, dynamic> json) =>
      _$MarkPaidRequestFromJson(json);
}
