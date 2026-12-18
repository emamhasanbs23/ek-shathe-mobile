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
