// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settlement_responses.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SettlementSnapshotResponse _$SettlementSnapshotResponseFromJson(
  Map<String, dynamic> json,
) => _SettlementSnapshotResponse(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : SettlementSnapshotDto.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SettlementSnapshotResponseToJson(
  _SettlementSnapshotResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

_SettlementResponse _$SettlementResponseFromJson(Map<String, dynamic> json) =>
    _SettlementResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : SettlementDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SettlementResponseToJson(_SettlementResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

_ProofUploadUrlResponse _$ProofUploadUrlResponseFromJson(
  Map<String, dynamic> json,
) => _ProofUploadUrlResponse(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : ProofUploadUrlDto.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ProofUploadUrlResponseToJson(
  _ProofUploadUrlResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};
