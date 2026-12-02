import 'package:ek_shathe_mobile/core/network/api/notification_api.dart';
import 'package:ek_shathe_mobile/core/network/dio_client.dart';
import 'package:ek_shathe_mobile/features/notifications/data/models/notification_dto.dart';
import 'package:ek_shathe_mobile/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:ek_shathe_mobile/features/notifications/domain/repositories/notification_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notification_providers.g.dart';

@Riverpod(keepAlive: true)
NotificationApi notificationApi(Ref ref) =>
    NotificationApi(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
NotificationRepository notificationRepository(Ref ref) {
  return NotificationRepositoryImpl(api: ref.watch(notificationApiProvider));
}

@riverpod
Future<List<NotificationDto>> notificationsFeed(Ref ref) async {
  final result =
      await ref.watch(notificationRepositoryProvider).listNotifications();
  return switch (result) {
    Left(:final value) => throw value,
    Right(:final value) => value,
  };
}

@riverpod
Future<int> notificationsUnreadCount(Ref ref) async {
  final result = await ref.watch(notificationRepositoryProvider).unreadCount();
  return switch (result) {
    Left(:final value) => throw value,
    Right(:final value) => value,
  };
}

@riverpod
class NotificationActionController extends _$NotificationActionController {
  @override
  AsyncValue<String?> build() => const AsyncData(null);

  void _invalidate() {
    ref.invalidate(notificationsFeedProvider);
    ref.invalidate(notificationsUnreadCountProvider);
  }

  Future<NotificationDto?> markRead(int id) async {
    state = const AsyncLoading();
    final result =
        await ref.read(notificationRepositoryProvider).markRead(id);
    switch (result) {
      case Left(:final value):
        state = AsyncError(value, StackTrace.current);
        return null;
      case Right(:final value):
        _invalidate();
        state = const AsyncData(null);
        return value;
    }
  }

  Future<bool> markAllRead() async {
    state = const AsyncLoading();
    final result =
        await ref.read(notificationRepositoryProvider).markAllRead();
    switch (result) {
      case Left(:final value):
        state = AsyncError(value, StackTrace.current);
        return false;
      case Right():
        _invalidate();
        state = const AsyncData(null);
        return true;
    }
  }
}
