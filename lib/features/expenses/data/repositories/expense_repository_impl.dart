import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/logger/app_logger.dart';
import 'package:ek_shathe_mobile/core/network/api/expense_api.dart';
import 'package:ek_shathe_mobile/core/network/network_guard.dart';
import 'package:ek_shathe_mobile/features/expenses/data/models/expense_dto.dart';
import 'package:ek_shathe_mobile/features/expenses/data/models/expense_requests.dart';
import 'package:ek_shathe_mobile/features/expenses/domain/repositories/expense_repository.dart';
import 'package:fpdart/fpdart.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {
  ExpenseRepositoryImpl({required ExpenseApi api, required Dio uploadDio})
    : _api = api,
      _uploadDio = uploadDio;

  final ExpenseApi _api;
  final Dio _uploadDio;

  Future<Either<Failure, T>> _run<T>(
    String tag,
    Future<T> Function() action,
  ) async {
    try {
      return Right(await action());
    } on Failure catch (failure) {
      AppLogger.w('$tag rejected: ${failure.message}');
      return Left(failure);
    } on Object catch (error, stackTrace) {
      AppLogger.e(tag, error: error, stackTrace: stackTrace);
      return const Left(UnexpectedFailure());
    }
  }

  @override
  Future<Either<Failure, List<ExpenseDto>>> listExpenses(int tripId) {
    return _run('ExpenseRepository.listExpenses', () async {
      final response = await guardApi(
        'ExpenseRepository.listExpenses',
        () => _api.listExpenses(tripId),
      );
      return response.data;
    });
  }

  @override
  Future<Either<Failure, ExpenseDto>> createExpense({
    required int tripId,
    required String title,
    required String amount,
    required int paidBy,
    required String type,
    List<int>? participantUserIds,
    String? category,
    String? receiptObjectKey,
  }) {
    return _run('ExpenseRepository.createExpense', () async {
      final response = await guardApi(
        'ExpenseRepository.createExpense',
        () => _api.createExpense(
          tripId,
          CreateExpenseRequest(
            title: title,
            amount: amount,
            paidBy: paidBy,
            type: type,
            participantUserIds: participantUserIds,
            category: category,
            receiptObjectKey: receiptObjectKey,
          ),
        ),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  /// PUTs the image bytes to the signed [url] (S3, or the API behind ngrok).
  Future<void> _putReceipt(
    String url,
    Uint8List bytes,
    String contentType,
  ) async {
    Future<void> attempt() => _uploadDio.put<void>(
      url,
      data: bytes,
      options: Options(
        headers: {
          Headers.contentTypeHeader: contentType,
          Headers.contentLengthHeader: bytes.length,
        },
        persistentConnection: false,
        receiveTimeout: const Duration(seconds: 60),
        sendTimeout: const Duration(seconds: 60),
      ),
    );

    try {
      await attempt();
    } on DioException catch (error) {
      if (error.type != DioExceptionType.connectionError) rethrow;
      AppLogger.w('Receipt upload connection dropped, retrying once');
      await attempt();
    }
  }

  @override
  Future<Either<Failure, String>> uploadReceipt({
    required int tripId,
    required Uint8List bytes,
    required String contentType,
  }) {
    return _run('ExpenseRepository.uploadReceipt', () async {
      final uploadMeta = await guardApi(
        'ExpenseRepository.createReceiptUploadUrl',
        () => _api.createReceiptUploadUrl(
          tripId,
          ReceiptUploadUrlRequest(contentType: contentType),
        ),
      );
      final meta = uploadMeta.data;
      if (meta == null) throw const UnexpectedFailure();

      await guard(
        'ExpenseRepository.putReceipt',
        () => _putReceipt(meta.uploadUrl, bytes, contentType),
      );
      return meta.objectKey;
    });
  }

  @override
  Future<Either<Failure, ExpenseDto>> getExpense({
    required int tripId,
    required int expenseId,
  }) {
    return _run('ExpenseRepository.getExpense', () async {
      final response = await guardApi(
        'ExpenseRepository.getExpense',
        () => _api.getExpense(tripId, expenseId),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  @override
  Future<Either<Failure, ExpenseDto>> updateExpense({
    required int tripId,
    required int expenseId,
    String? title,
    String? category,
    String? amount,
    int? paidBy,
    String? type,
    List<int>? participantUserIds,
  }) {
    return _run('ExpenseRepository.updateExpense', () async {
      final response = await guardApi(
        'ExpenseRepository.updateExpense',
        () => _api.updateExpense(
          tripId,
          expenseId,
          UpdateExpenseRequest(
            title: title,
            category: category,
            amount: amount,
            paidBy: paidBy,
            type: type,
            participantUserIds: participantUserIds,
          ),
        ),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  @override
  Future<Either<Failure, int>> deleteExpense({
    required int tripId,
    required int expenseId,
  }) {
    return _run('ExpenseRepository.deleteExpense', () async {
      final response = await guardApi(
        'ExpenseRepository.deleteExpense',
        () => _api.deleteExpense(tripId, expenseId),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data.id;
    });
  }

  @override
  Future<Either<Failure, List<BalanceDto>>> getBalances(int tripId) {
    return _run('ExpenseRepository.getBalances', () async {
      final response = await guardApi(
        'ExpenseRepository.getBalances',
        () => _api.getBalances(tripId),
      );
      return response.data;
    });
  }
}
