import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/network/api/expense_api.dart';
import 'package:ek_shathe_mobile/core/network/dio_client.dart';
import 'package:ek_shathe_mobile/features/expenses/data/models/expense_dto.dart';
import 'package:ek_shathe_mobile/features/expenses/data/repositories/expense_repository_impl.dart';
import 'package:ek_shathe_mobile/features/expenses/domain/repositories/expense_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'expense_providers.g.dart';

@Riverpod(keepAlive: true)
ExpenseApi expenseApi(Ref ref) => ExpenseApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
ExpenseRepository expenseRepository(Ref ref) {
  return ExpenseRepositoryImpl(api: ref.watch(expenseApiProvider));
}

@riverpod
Future<List<ExpenseDto>> tripExpenses(Ref ref, int tripId) async {
  final result = await ref.watch(expenseRepositoryProvider).listExpenses(tripId);
  return switch (result) {
    Left(:final value) => throw value,
    Right(:final value) => value,
  };
}

@riverpod
Future<ExpenseDto> expenseDetail(Ref ref, int tripId, int expenseId) async {
  final result = await ref.watch(expenseRepositoryProvider).getExpense(
        tripId: tripId,
        expenseId: expenseId,
      );
  return switch (result) {
    Left(:final value) => throw value,
    Right(:final value) => value,
  };
}

@riverpod
Future<List<ExpenseAdjustmentDto>> expenseAdjustments(
  Ref ref,
  int tripId,
  int expenseId,
) async {
  final result = await ref.watch(expenseRepositoryProvider).listAdjustments(
        tripId: tripId,
        expenseId: expenseId,
      );
  return switch (result) {
    Left(:final value) => throw value,
    Right(:final value) => value,
  };
}

@riverpod
Future<List<BalanceDto>> tripBalances(Ref ref, int tripId) async {
  final result = await ref.watch(expenseRepositoryProvider).getBalances(tripId);
  return switch (result) {
    Left(:final value) => throw value,
    Right(:final value) => value,
  };
}

@riverpod
class ExpenseActionController extends _$ExpenseActionController {
  @override
  AsyncValue<String?> build() => const AsyncData(null);

  void _invalidate(int tripId, {int? expenseId}) {
    ref.invalidate(tripExpensesProvider(tripId));
    ref.invalidate(tripBalancesProvider(tripId));
    if (expenseId != null) {
      ref.invalidate(expenseDetailProvider(tripId, expenseId));
      ref.invalidate(expenseAdjustmentsProvider(tripId, expenseId));
    }
  }

  Future<ExpenseDto?> create({
    required int tripId,
    required String title,
    required String amount,
    required int paidBy,
    required String type,
    List<int>? participantUserIds,
    String? category,
  }) async {
    state = const AsyncLoading();
    final result = await ref.read(expenseRepositoryProvider).createExpense(
          tripId: tripId,
          title: title,
          amount: amount,
          paidBy: paidBy,
          type: type,
          participantUserIds: participantUserIds,
          category: category,
        );
    switch (result) {
      case Left(:final value):
        state = AsyncError(value, StackTrace.current);
        return null;
      case Right(:final value):
        _invalidate(tripId);
        state = const AsyncData('created');
        return value;
    }
  }

  Future<bool> delete({required int tripId, required int expenseId}) async {
    state = const AsyncLoading();
    final result = await ref.read(expenseRepositoryProvider).deleteExpense(
          tripId: tripId,
          expenseId: expenseId,
        );
    return switch (result) {
      Left(:final value) => _fail(value),
      Right() => _ok(tripId, expenseId: expenseId),
    };
  }

  Future<bool> addAdjustment({
    required int tripId,
    required int expenseId,
    required String amount,
    required String reason,
  }) async {
    state = const AsyncLoading();
    final result = await ref.read(expenseRepositoryProvider).addAdjustment(
          tripId: tripId,
          expenseId: expenseId,
          amount: amount,
          reason: reason,
        );
    return switch (result) {
      Left(:final value) => _fail(value),
      Right() => _ok(tripId, expenseId: expenseId),
    };
  }

  bool _fail(Failure failure) {
    state = AsyncError(failure, StackTrace.current);
    return false;
  }

  bool _ok(int tripId, {int? expenseId}) {
    _invalidate(tripId, expenseId: expenseId);
    state = const AsyncData('ok');
    return true;
  }
}
