import 'package:freezed_annotation/freezed_annotation.dart';

part 'expense_dto.freezed.dart';
part 'expense_dto.g.dart';

@freezed
abstract class ExpenseParticipantDto with _$ExpenseParticipantDto {
  const factory ExpenseParticipantDto({
    required int id,
    required int expenseId,
    required int userId,
    required String shareAmount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ExpenseParticipantDto;

  factory ExpenseParticipantDto.fromJson(Map<String, dynamic> json) =>
      _$ExpenseParticipantDtoFromJson(json);
}

@freezed
abstract class ExpenseDto with _$ExpenseDto {
  const factory ExpenseDto({
    required int id,
    required int tripId,
    required int createdBy,
    required int paidBy,
    required String title,
    required String amount,
    required String type,
    String? category,
    required String status,
    @Default([]) List<ExpenseParticipantDto> participants,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ExpenseDto;

  factory ExpenseDto.fromJson(Map<String, dynamic> json) =>
      _$ExpenseDtoFromJson(json);
}

@freezed
abstract class ExpenseAdjustmentDto with _$ExpenseAdjustmentDto {
  const factory ExpenseAdjustmentDto({
    required int id,
    required int expenseId,
    required int tripId,
    required int createdBy,
    required String amount,
    required String reason,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ExpenseAdjustmentDto;

  factory ExpenseAdjustmentDto.fromJson(Map<String, dynamic> json) =>
      _$ExpenseAdjustmentDtoFromJson(json);
}

@freezed
abstract class BalanceDto with _$BalanceDto {
  const factory BalanceDto({
    required int userId,
    required String totalPaid,
    required String totalOwed,
    required String net,
  }) = _BalanceDto;

  factory BalanceDto.fromJson(Map<String, dynamic> json) =>
      _$BalanceDtoFromJson(json);
}
