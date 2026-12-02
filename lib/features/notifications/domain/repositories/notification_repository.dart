import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/features/notifications/data/models/notification_dto.dart';
import 'package:fpdart/fpdart.dart';

abstract class NotificationRepository {
  Future<Either<Failure, List<NotificationDto>>> listNotifications({
    int limit = 50,
    int offset = 0,
  });

  Future<Either<Failure, int>> unreadCount();

  Future<Either<Failure, NotificationDto>> markRead(int id);

  Future<Either<Failure, int>> markAllRead();
}
