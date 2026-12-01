import 'package:dio/dio.dart';
import 'package:ek_shathe_mobile/features/expenses/data/models/expense_requests.dart';
import 'package:ek_shathe_mobile/features/expenses/data/models/expense_responses.dart';
import 'package:retrofit/retrofit.dart';

part 'expense_api.g.dart';

@RestApi()
abstract class ExpenseApi {
  factory ExpenseApi(Dio dio, {String baseUrl}) = _ExpenseApi;

  @GET('/api/v1/trips/{tripId}/expenses')
  Future<ExpenseListResponse> listExpenses(
    @Path('tripId') int tripId, {
    CancelToken? cancelToken,
  });

  @POST('/api/v1/trips/{tripId}/expenses')
  Future<ExpenseResponse> createExpense(
    @Path('tripId') int tripId,
    @Body() CreateExpenseRequest request, {
    CancelToken? cancelToken,
  });

  @GET('/api/v1/trips/{tripId}/expenses/{expenseId}')
  Future<ExpenseResponse> getExpense(
    @Path('tripId') int tripId,
    @Path('expenseId') int expenseId, {
    CancelToken? cancelToken,
  });

  @PATCH('/api/v1/trips/{tripId}/expenses/{expenseId}')
  Future<ExpenseResponse> updateExpense(
    @Path('tripId') int tripId,
    @Path('expenseId') int expenseId,
    @Body() UpdateExpenseRequest request, {
    CancelToken? cancelToken,
  });

  @DELETE('/api/v1/trips/{tripId}/expenses/{expenseId}')
  Future<DeleteExpenseResponse> deleteExpense(
    @Path('tripId') int tripId,
    @Path('expenseId') int expenseId, {
    CancelToken? cancelToken,
  });

  @GET('/api/v1/trips/{tripId}/expenses/{expenseId}/adjustments')
  Future<ExpenseAdjustmentListResponse> listAdjustments(
    @Path('tripId') int tripId,
    @Path('expenseId') int expenseId, {
    CancelToken? cancelToken,
  });

  @POST('/api/v1/trips/{tripId}/expenses/{expenseId}/adjustments')
  Future<ExpenseAdjustmentResponse> addAdjustment(
    @Path('tripId') int tripId,
    @Path('expenseId') int expenseId,
    @Body() CreateAdjustmentRequest request, {
    CancelToken? cancelToken,
  });

  @GET('/api/v1/trips/{tripId}/balances')
  Future<BalanceListResponse> getBalances(
    @Path('tripId') int tripId, {
    CancelToken? cancelToken,
  });
}
