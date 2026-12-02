import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/logger/app_logger.dart';
import 'package:ek_shathe_mobile/core/network/api/notification_api.dart';
import 'package:ek_shathe_mobile/core/network/network_guard.dart';
import 'package:ek_shathe_mobile/features/notifications/data/models/notification_dto.dart';
import 'package:ek_shathe_mobile/features/notifications/domain/repositories/notification_repository.dart';
import 'package:fpdart/fpdart.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  NotificationRepositoryImpl({required NotificationApi api}) : _api = api;

  final NotificationApi _api;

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
  Future<Either<Failure, List<NotificationDto>>> listNotifications({
    int limit = 50,
    int offset = 0,
  }) {
    return _run('NotificationRepository.listNotifications', () async {
      final response = await guardApi(
        'NotificationRepository.listNotifications',
        () => _api.listNotifications(limit: limit, offset: offset),
      );
      return response.data;
    });
  }

  @override
  Future<Either<Failure, int>> unreadCount() {
    return _run('NotificationRepository.unreadCount', () async {
      final response = await guardApi(
        'NotificationRepository.unreadCount',
        () => _api.unreadCount(),
      );
      return response.data?.count ?? 0;
    });
  }

  @override
  Future<Either<Failure, NotificationDto>> markRead(int id) {
    return _run('NotificationRepository.markRead', () async {
      final response = await guardApi(
        'NotificationRepository.markRead',
        () => _api.markRead(id),
      );
      final data = response.data;
      if (data == null) throw const UnexpectedFailure();
      return data;
    });
  }

  @override
  Future<Either<Failure, int>> markAllRead() {
    return _run('NotificationRepository.markAllRead', () async {
      final response = await guardApi(
        'NotificationRepository.markAllRead',
        () => _api.markAllRead(),
      );
      return response.data?.updated ?? 0;
    });
  }
}
