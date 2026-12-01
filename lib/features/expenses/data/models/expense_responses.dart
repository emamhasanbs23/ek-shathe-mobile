import 'package:ek_shathe_mobile/core/network/api/api_envelope.dart';
import 'package:ek_shathe_mobile/features/expenses/data/models/expense_dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'expense_responses.freezed.dart';
part 'expense_responses.g.dart';

@freezed
abstract class ExpenseResponse with _$ExpenseResponse implements ApiResponse {
  const factory ExpenseResponse({
    bool? success,
    String? message,
    ExpenseDto? data,
  }) = _ExpenseResponse;

  factory ExpenseResponse.fromJson(Map<String, dynamic> json) =>
      _$ExpenseResponseFromJson(json);
}

@freezed
abstract class ExpenseListResponse
    with _$ExpenseListResponse
    implements ApiResponse {
  const factory ExpenseListResponse({
    bool? success,
    String? message,
    @Default([]) List<ExpenseDto> data,
  }) = _ExpenseListResponse;

  factory ExpenseListResponse.fromJson(Map<String, dynamic> json) =>
      _$ExpenseListResponseFromJson(json);
}

@freezed
abstract class ExpenseAdjustmentResponse
    with _$ExpenseAdjustmentResponse
    implements ApiResponse {
  const factory ExpenseAdjustmentResponse({
    bool? success,
    String? message,
    ExpenseAdjustmentDto? data,
  }) = _ExpenseAdjustmentResponse;

  factory ExpenseAdjustmentResponse.fromJson(Map<String, dynamic> json) =>
      _$ExpenseAdjustmentResponseFromJson(json);
}

@freezed
abstract class ExpenseAdjustmentListResponse
    with _$ExpenseAdjustmentListResponse
    implements ApiResponse {
  const factory ExpenseAdjustmentListResponse({
    bool? success,
    String? message,
    @Default([]) List<ExpenseAdjustmentDto> data,
  }) = _ExpenseAdjustmentListResponse;

  factory ExpenseAdjustmentListResponse.fromJson(Map<String, dynamic> json) =>
      _$ExpenseAdjustmentListResponseFromJson(json);
}

@freezed
abstract class BalanceListResponse
    with _$BalanceListResponse
    implements ApiResponse {
  const factory BalanceListResponse({
    bool? success,
    String? message,
    @Default([]) List<BalanceDto> data,
  }) = _BalanceListResponse;

  factory BalanceListResponse.fromJson(Map<String, dynamic> json) =>
      _$BalanceListResponseFromJson(json);
}

@freezed
abstract class DeleteExpenseData with _$DeleteExpenseData {
  const factory DeleteExpenseData({required int id}) = _DeleteExpenseData;

  factory DeleteExpenseData.fromJson(Map<String, dynamic> json) =>
      _$DeleteExpenseDataFromJson(json);
}

@freezed
abstract class DeleteExpenseResponse
    with _$DeleteExpenseResponse
    implements ApiResponse {
  const factory DeleteExpenseResponse({
    bool? success,
    String? message,
    DeleteExpenseData? data,
  }) = _DeleteExpenseResponse;

  factory DeleteExpenseResponse.fromJson(Map<String, dynamic> json) =>
      _$DeleteExpenseResponseFromJson(json);
}
