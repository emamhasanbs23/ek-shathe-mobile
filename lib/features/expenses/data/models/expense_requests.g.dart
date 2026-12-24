// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_requests.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateExpenseRequest _$CreateExpenseRequestFromJson(
  Map<String, dynamic> json,
) => _CreateExpenseRequest(
  title: json['title'] as String,
  amount: json['amount'] as String,
  paidBy: (json['paidBy'] as num).toInt(),
  type: json['type'] as String,
  participantUserIds: (json['participantUserIds'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  category: json['category'] as String?,
  receiptObjectKey: json['receiptObjectKey'] as String?,
);

Map<String, dynamic> _$CreateExpenseRequestToJson(
  _CreateExpenseRequest instance,
) => <String, dynamic>{
  'title': instance.title,
  'amount': instance.amount,
  'paidBy': instance.paidBy,
  'type': instance.type,
  'participantUserIds': instance.participantUserIds,
  'category': instance.category,
  'receiptObjectKey': instance.receiptObjectKey,
};

_UpdateExpenseRequest _$UpdateExpenseRequestFromJson(
  Map<String, dynamic> json,
) => _UpdateExpenseRequest(
  title: json['title'] as String?,
  category: json['category'] as String?,
  amount: json['amount'] as String?,
  paidBy: (json['paidBy'] as num?)?.toInt(),
  type: json['type'] as String?,
  participantUserIds: (json['participantUserIds'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
);

Map<String, dynamic> _$UpdateExpenseRequestToJson(
  _UpdateExpenseRequest instance,
) => <String, dynamic>{
  'title': instance.title,
  'category': instance.category,
  'amount': instance.amount,
  'paidBy': instance.paidBy,
  'type': instance.type,
  'participantUserIds': instance.participantUserIds,
};

_ReceiptUploadUrlRequest _$ReceiptUploadUrlRequestFromJson(
  Map<String, dynamic> json,
) => _ReceiptUploadUrlRequest(contentType: json['contentType'] as String);

Map<String, dynamic> _$ReceiptUploadUrlRequestToJson(
  _ReceiptUploadUrlRequest instance,
) => <String, dynamic>{'contentType': instance.contentType};

_ReceiptUploadUrlDto _$ReceiptUploadUrlDtoFromJson(Map<String, dynamic> json) =>
    _ReceiptUploadUrlDto(
      uploadUrl: json['uploadUrl'] as String,
      objectKey: json['objectKey'] as String,
      publicUrl: json['publicUrl'] as String,
      expiresIn: (json['expiresIn'] as num).toInt(),
    );

Map<String, dynamic> _$ReceiptUploadUrlDtoToJson(
  _ReceiptUploadUrlDto instance,
) => <String, dynamic>{
  'uploadUrl': instance.uploadUrl,
  'objectKey': instance.objectKey,
  'publicUrl': instance.publicUrl,
  'expiresIn': instance.expiresIn,
};
