import 'package:dio/dio.dart';
import 'package:ek_shathe_mobile/features/settlements/data/models/settlement_dto.dart';
import 'package:ek_shathe_mobile/features/settlements/data/models/settlement_responses.dart';
import 'package:retrofit/retrofit.dart';

part 'settlement_api.g.dart';

@RestApi()
abstract class SettlementApi {
  factory SettlementApi(Dio dio, {String baseUrl}) = _SettlementApi;

  @GET('/api/v1/trips/{tripId}/settlements')
  Future<SettlementSnapshotResponse> getSettlement(
    @Path('tripId') int tripId, {
    CancelToken? cancelToken,
  });

  @POST('/api/v1/trips/{tripId}/settlements')
  Future<SettlementSnapshotResponse> generateSettlement(
    @Path('tripId') int tripId, {
    CancelToken? cancelToken,
  });

  @POST('/api/v1/trips/{tripId}/settlements/{settlementId}/proof/upload-url')
  Future<ProofUploadUrlResponse> createProofUploadUrl(
    @Path('tripId') int tripId,
    @Path('settlementId') int settlementId,
    @Body() ProofUploadUrlRequest request, {
    CancelToken? cancelToken,
  });

  @POST('/api/v1/trips/{tripId}/settlements/{settlementId}/mark-paid')
  Future<SettlementResponse> markPaid(
    @Path('tripId') int tripId,
    @Path('settlementId') int settlementId,
    @Body() MarkPaidRequest request, {
    CancelToken? cancelToken,
  });

  @POST('/api/v1/trips/{tripId}/settlements/{settlementId}/confirm')
  Future<SettlementResponse> confirmPayment(
    @Path('tripId') int tripId,
    @Path('settlementId') int settlementId, {
    CancelToken? cancelToken,
  });
}
