import 'package:dio/dio.dart';
import 'package:ek_shathe_mobile/features/notifications/data/models/notification_responses.dart';
import 'package:retrofit/retrofit.dart';

part 'notification_api.g.dart';

@RestApi()
abstract class NotificationApi {
  factory NotificationApi(Dio dio, {String baseUrl}) = _NotificationApi;

  @GET('/api/v1/notifications')
  Future<NotificationListResponse> listNotifications({
    @Query('limit') int limit = 50,
    @Query('offset') int offset = 0,
    CancelToken? cancelToken,
  });

  @GET('/api/v1/notifications/unread-count')
  Future<UnreadCountResponse> unreadCount({CancelToken? cancelToken});

  @POST('/api/v1/notifications/{id}/read')
  Future<NotificationResponse> markRead(
    @Path('id') int id, {
    CancelToken? cancelToken,
  });

  @POST('/api/v1/notifications/read-all')
  Future<MarkAllReadResponse> markAllRead({CancelToken? cancelToken});
}
