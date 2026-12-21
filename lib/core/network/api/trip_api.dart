import 'package:dio/dio.dart';
import 'package:ek_shathe_mobile/core/network/api/api_endpoints.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/bookmark_responses.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/create_trip_request.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/join_request_body.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_responses.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/update_trip_status_request.dart';
import 'package:retrofit/retrofit.dart';

part 'trip_api.g.dart';

@RestApi()
abstract class TripApi {
  factory TripApi(Dio dio, {String baseUrl}) = _TripApi;

  @POST(TripEndpoints.trips)
  Future<TripResponse> createTrip(
    @Body() CreateTripRequest request, {
    CancelToken? cancelToken,
  });

  @GET(TripEndpoints.mine)
  Future<TripListResponse> listMine({
    @Query('q') String? q,
    CancelToken? cancelToken,
  });

  @GET(TripEndpoints.discover)
  Future<TripListResponse> discover({
    @Query('q') String? q,
    @Query('from') String? from,
    @Query('to') String? to,
    CancelToken? cancelToken,
  });

  /// The user's saved trips, newest bookmark first.
  @GET(BookmarkEndpoints.bookmarks)
  Future<TripListResponse> listBookmarks({CancelToken? cancelToken});

  /// Idempotent save.
  @PUT('/api/v1/trips/{tripId}/bookmark')
  Future<BookmarkStatusResponse> addBookmark(
    @Path('tripId') int tripId, {
    CancelToken? cancelToken,
  });

  /// Idempotent remove.
  @DELETE('/api/v1/trips/{tripId}/bookmark')
  Future<BookmarkStatusResponse> removeBookmark(
    @Path('tripId') int tripId, {
    CancelToken? cancelToken,
  });

  @GET('/api/v1/trips/{tripId}')
  Future<TripResponse> getTrip(
    @Path('tripId') int tripId, {
    CancelToken? cancelToken,
  });

  @POST('/api/v1/trips/{tripId}/join-requests')
  Future<JoinRequestResponse> createJoinRequest(
    @Path('tripId') int tripId,
    @Body() JoinRequestBody body, {
    CancelToken? cancelToken,
  });

  @GET('/api/v1/trips/{tripId}/join-requests')
  Future<JoinRequestListResponse> listJoinRequests(
    @Path('tripId') int tripId, {
    @Query('status') String? status,
    CancelToken? cancelToken,
  });

  @GET('/api/v1/trips/{tripId}/join-requests/me')
  Future<JoinRequestResponse> getMyJoinRequest(
    @Path('tripId') int tripId, {
    CancelToken? cancelToken,
  });

  @POST('/api/v1/trips/{tripId}/join-requests/{requestId}/accept')
  Future<AcceptJoinResponse> acceptJoinRequest(
    @Path('tripId') int tripId,
    @Path('requestId') int requestId, {
    CancelToken? cancelToken,
  });

  @POST('/api/v1/trips/{tripId}/join-requests/{requestId}/reject')
  Future<JoinRequestResponse> rejectJoinRequest(
    @Path('tripId') int tripId,
    @Path('requestId') int requestId, {
    CancelToken? cancelToken,
  });

  @GET('/api/v1/trips/{tripId}/members')
  Future<MemberListResponse> listMembers(
    @Path('tripId') int tripId, {
    CancelToken? cancelToken,
  });

  @PATCH('/api/v1/trips/{tripId}/status')
  Future<TripResponse> updateStatus(
    @Path('tripId') int tripId,
    @Body() UpdateTripStatusRequest request, {
    CancelToken? cancelToken,
  });

  @POST('/api/v1/trips/{tripId}/complete')
  Future<TripResponse> completeTrip(
    @Path('tripId') int tripId, {
    CancelToken? cancelToken,
  });
}
