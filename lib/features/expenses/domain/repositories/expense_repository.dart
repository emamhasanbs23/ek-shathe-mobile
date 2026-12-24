import 'dart:typed_data';

import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/features/expenses/data/models/expense_dto.dart';
import 'package:fpdart/fpdart.dart';

abstract class ExpenseRepository {
  Future<Either<Failure, List<ExpenseDto>>> listExpenses(int tripId);

  Future<Either<Failure, ExpenseDto>> createExpense({
    required int tripId,
    required String title,
    required String amount,
    required int paidBy,
    required String type,
    List<int>? participantUserIds,
    String? category,
    String? receiptObjectKey,
  });

  /// Uploads a receipt image and returns the object key to attach on create.
  Future<Either<Failure, String>> uploadReceipt({
    required int tripId,
    required Uint8List bytes,
    required String contentType,
  });

  Future<Either<Failure, ExpenseDto>> getExpense({
    required int tripId,
    required int expenseId,
  });

  Future<Either<Failure, ExpenseDto>> updateExpense({
    required int tripId,
    required int expenseId,
    String? title,
    String? category,
    String? amount,
    int? paidBy,
    String? type,
    List<int>? participantUserIds,
  });

  Future<Either<Failure, int>> deleteExpense({
    required int tripId,
    required int expenseId,
  });

  Future<Either<Failure, List<BalanceDto>>> getBalances(int tripId);
}
