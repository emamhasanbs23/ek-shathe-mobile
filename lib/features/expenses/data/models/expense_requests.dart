import 'package:freezed_annotation/freezed_annotation.dart';

part 'expense_requests.freezed.dart';
part 'expense_requests.g.dart';

@freezed
abstract class CreateExpenseRequest with _$CreateExpenseRequest {
  const factory CreateExpenseRequest({
    required String title,
    required String amount,
    required int paidBy,
    required String type,
    List<int>? participantUserIds,
    String? category,
  }) = _CreateExpenseRequest;

  factory CreateExpenseRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateExpenseRequestFromJson(json);
}

@freezed
abstract class UpdateExpenseRequest with _$UpdateExpenseRequest {
  const factory UpdateExpenseRequest({
    String? title,
    String? category,
    String? amount,
    int? paidBy,
    String? type,
    List<int>? participantUserIds,
  }) = _UpdateExpenseRequest;

  factory UpdateExpenseRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateExpenseRequestFromJson(json);
}

@freezed
abstract class CreateAdjustmentRequest with _$CreateAdjustmentRequest {
  const factory CreateAdjustmentRequest({
    required String amount,
    required String reason,
  }) = _CreateAdjustmentRequest;

  factory CreateAdjustmentRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateAdjustmentRequestFromJson(json);
}
