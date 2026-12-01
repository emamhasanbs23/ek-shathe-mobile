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

  Future<Either<Failure, List<ExpenseAdjustmentDto>>> listAdjustments({
    required int tripId,
    required int expenseId,
  });

  Future<Either<Failure, ExpenseAdjustmentDto>> addAdjustment({
    required int tripId,
    required int expenseId,
    required String amount,
    required String reason,
  });

  Future<Either<Failure, List<BalanceDto>>> getBalances(int tripId);
}
