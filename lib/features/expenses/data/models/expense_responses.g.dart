// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_responses.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExpenseResponse _$ExpenseResponseFromJson(Map<String, dynamic> json) =>
    _ExpenseResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ExpenseDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ExpenseResponseToJson(_ExpenseResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

_ExpenseListResponse _$ExpenseListResponseFromJson(Map<String, dynamic> json) =>
    _ExpenseListResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => ExpenseDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ExpenseListResponseToJson(
  _ExpenseListResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

_BalanceListResponse _$BalanceListResponseFromJson(Map<String, dynamic> json) =>
    _BalanceListResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => BalanceDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$BalanceListResponseToJson(
  _BalanceListResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

_DeleteExpenseData _$DeleteExpenseDataFromJson(Map<String, dynamic> json) =>
    _DeleteExpenseData(id: (json['id'] as num).toInt());

Map<String, dynamic> _$DeleteExpenseDataToJson(_DeleteExpenseData instance) =>
    <String, dynamic>{'id': instance.id};

_DeleteExpenseResponse _$DeleteExpenseResponseFromJson(
  Map<String, dynamic> json,
) => _DeleteExpenseResponse(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : DeleteExpenseData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DeleteExpenseResponseToJson(
  _DeleteExpenseResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

_ReceiptUploadUrlResponse _$ReceiptUploadUrlResponseFromJson(
  Map<String, dynamic> json,
) => _ReceiptUploadUrlResponse(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : ReceiptUploadUrlDto.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ReceiptUploadUrlResponseToJson(
  _ReceiptUploadUrlResponse instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};
