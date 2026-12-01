// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExpenseParticipantDto _$ExpenseParticipantDtoFromJson(
  Map<String, dynamic> json,
) => _ExpenseParticipantDto(
  id: (json['id'] as num).toInt(),
  expenseId: (json['expenseId'] as num).toInt(),
  userId: (json['userId'] as num).toInt(),
  shareAmount: json['shareAmount'] as String,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$ExpenseParticipantDtoToJson(
  _ExpenseParticipantDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'expenseId': instance.expenseId,
  'userId': instance.userId,
  'shareAmount': instance.shareAmount,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};

_ExpenseDto _$ExpenseDtoFromJson(Map<String, dynamic> json) => _ExpenseDto(
  id: (json['id'] as num).toInt(),
  tripId: (json['tripId'] as num).toInt(),
  createdBy: (json['createdBy'] as num).toInt(),
  paidBy: (json['paidBy'] as num).toInt(),
  title: json['title'] as String,
  amount: json['amount'] as String,
  type: json['type'] as String,
  category: json['category'] as String?,
  status: json['status'] as String,
  participants:
      (json['participants'] as List<dynamic>?)
          ?.map(
            (e) => ExpenseParticipantDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$ExpenseDtoToJson(_ExpenseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tripId': instance.tripId,
      'createdBy': instance.createdBy,
      'paidBy': instance.paidBy,
      'title': instance.title,
      'amount': instance.amount,
      'type': instance.type,
      'category': instance.category,
      'status': instance.status,
      'participants': instance.participants,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_ExpenseAdjustmentDto _$ExpenseAdjustmentDtoFromJson(
  Map<String, dynamic> json,
) => _ExpenseAdjustmentDto(
  id: (json['id'] as num).toInt(),
  expenseId: (json['expenseId'] as num).toInt(),
  tripId: (json['tripId'] as num).toInt(),
  createdBy: (json['createdBy'] as num).toInt(),
  amount: json['amount'] as String,
  reason: json['reason'] as String,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$ExpenseAdjustmentDtoToJson(
  _ExpenseAdjustmentDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'expenseId': instance.expenseId,
  'tripId': instance.tripId,
  'createdBy': instance.createdBy,
  'amount': instance.amount,
  'reason': instance.reason,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};

_BalanceDto _$BalanceDtoFromJson(Map<String, dynamic> json) => _BalanceDto(
  userId: (json['userId'] as num).toInt(),
  totalPaid: json['totalPaid'] as String,
  totalOwed: json['totalOwed'] as String,
  net: json['net'] as String,
);

Map<String, dynamic> _$BalanceDtoToJson(_BalanceDto instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'totalPaid': instance.totalPaid,
      'totalOwed': instance.totalOwed,
      'net': instance.net,
    };
