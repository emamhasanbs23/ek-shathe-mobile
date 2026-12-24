// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settlement_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SettlementPaymentDto _$SettlementPaymentDtoFromJson(
  Map<String, dynamic> json,
) => _SettlementPaymentDto(
  id: (json['id'] as num).toInt(),
  settlementId: (json['settlementId'] as num).toInt(),
  amount: json['amount'] as String,
  status: json['status'] as String,
  proofUrl: json['proofUrl'] as String?,
  markedPaidAt: json['markedPaidAt'] == null
      ? null
      : DateTime.parse(json['markedPaidAt'] as String),
  confirmedAt: json['confirmedAt'] == null
      ? null
      : DateTime.parse(json['confirmedAt'] as String),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$SettlementPaymentDtoToJson(
  _SettlementPaymentDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'settlementId': instance.settlementId,
  'amount': instance.amount,
  'status': instance.status,
  'proofUrl': instance.proofUrl,
  'markedPaidAt': instance.markedPaidAt?.toIso8601String(),
  'confirmedAt': instance.confirmedAt?.toIso8601String(),
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};

_SettlementDto _$SettlementDtoFromJson(Map<String, dynamic> json) =>
    _SettlementDto(
      id: (json['id'] as num).toInt(),
      snapshotId: (json['snapshotId'] as num).toInt(),
      tripId: (json['tripId'] as num).toInt(),
      fromUserId: (json['fromUserId'] as num).toInt(),
      toUserId: (json['toUserId'] as num).toInt(),
      amount: json['amount'] as String,
      payment: json['payment'] == null
          ? null
          : SettlementPaymentDto.fromJson(
              json['payment'] as Map<String, dynamic>,
            ),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$SettlementDtoToJson(_SettlementDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'snapshotId': instance.snapshotId,
      'tripId': instance.tripId,
      'fromUserId': instance.fromUserId,
      'toUserId': instance.toUserId,
      'amount': instance.amount,
      'payment': instance.payment,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_SettlementSnapshotDto _$SettlementSnapshotDtoFromJson(
  Map<String, dynamic> json,
) => _SettlementSnapshotDto(
  id: (json['id'] as num).toInt(),
  tripId: (json['tripId'] as num).toInt(),
  generatedBy: (json['generatedBy'] as num).toInt(),
  status: json['status'] as String,
  balances:
      (json['balances'] as List<dynamic>?)
          ?.map((e) => BalanceDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  generatedAt: DateTime.parse(json['generatedAt'] as String),
  settlements:
      (json['settlements'] as List<dynamic>?)
          ?.map((e) => SettlementDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$SettlementSnapshotDtoToJson(
  _SettlementSnapshotDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'tripId': instance.tripId,
  'generatedBy': instance.generatedBy,
  'status': instance.status,
  'balances': instance.balances,
  'generatedAt': instance.generatedAt.toIso8601String(),
  'settlements': instance.settlements,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};

_ProofUploadUrlRequest _$ProofUploadUrlRequestFromJson(
  Map<String, dynamic> json,
) => _ProofUploadUrlRequest(contentType: json['contentType'] as String);

Map<String, dynamic> _$ProofUploadUrlRequestToJson(
  _ProofUploadUrlRequest instance,
) => <String, dynamic>{'contentType': instance.contentType};

_ProofUploadUrlDto _$ProofUploadUrlDtoFromJson(Map<String, dynamic> json) =>
    _ProofUploadUrlDto(
      uploadUrl: json['uploadUrl'] as String,
      objectKey: json['objectKey'] as String,
      publicUrl: json['publicUrl'] as String,
      expiresIn: (json['expiresIn'] as num).toInt(),
    );

Map<String, dynamic> _$ProofUploadUrlDtoToJson(_ProofUploadUrlDto instance) =>
    <String, dynamic>{
      'uploadUrl': instance.uploadUrl,
      'objectKey': instance.objectKey,
      'publicUrl': instance.publicUrl,
      'expiresIn': instance.expiresIn,
    };

_MarkPaidRequest _$MarkPaidRequestFromJson(Map<String, dynamic> json) =>
    _MarkPaidRequest(proofObjectKey: json['proofObjectKey'] as String?);

Map<String, dynamic> _$MarkPaidRequestToJson(_MarkPaidRequest instance) =>
    <String, dynamic>{'proofObjectKey': instance.proofObjectKey};
