import 'package:ek_shathe_mobile/core/network/api/notification_api.dart';
import 'package:ek_shathe_mobile/core/network/dio_client.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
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

/// Id of the signed-in user, or null when signed out. Notification providers
/// watch it so their keepAlive cache is dropped and refetched whenever the
/// account changes (logout, login as someone else), instead of showing the
/// previous user's feed and badge.
String? _watchUserId(Ref ref) => ref.watch(currentUserProvider).value?.id;

@Riverpod(keepAlive: true)
class NotificationsFeed extends _$NotificationsFeed {
  @override
  Future<List<NotificationDto>> build() async {
    if (_watchUserId(ref) == null) return const [];
    final result = await ref
        .read(notificationRepositoryProvider)
        .listNotifications();
    return switch (result) {
      Left(:final value) => throw value,
      Right(:final value) => value,
    };
  }

  /// Instantly mark every item as read in the in-memory feed.
  void applyMarkAllRead() {
    final items = state.value;
    if (items == null) return;
    final now = DateTime.now().toUtc();
    state = AsyncData([
      for (final n in items)
        if (n.readAt != null) n else n.copyWith(readAt: now),
    ]);
  }

  /// Replace one notification with its updated server DTO.
  void applyMarkRead(NotificationDto updated) {
    final items = state.value;
    if (items == null) return;
    state = AsyncData([
      for (final n in items)
        if (n.id == updated.id) updated else n,
    ]);
  }
}

@Riverpod(keepAlive: true)
class NotificationsUnreadCount extends _$NotificationsUnreadCount {
  @override
  Future<int> build() async {
    if (_watchUserId(ref) == null) return 0;
    final result = await ref.read(notificationRepositoryProvider).unreadCount();
    return switch (result) {
      Left(:final value) => throw value,
      Right(:final value) => value,
    };
  }

  // ignore: use_setters_to_change_properties
  void setCount(int count) {
    state = AsyncData(count < 0 ? 0 : count);
  }
}

/// Which slice of the feed the notifications screen is showing.
enum NotificationFilter { unread, all }

/// Selected tab on the notifications screen. Defaults to
/// [NotificationFilter.unread] and is reset to it each time the user enters
/// the screen from the bottom nav.
@Riverpod(keepAlive: true)
class NotificationFilterController extends _$NotificationFilterController {
  @override
  NotificationFilter build() => NotificationFilter.unread;

  void select(NotificationFilter filter) => state = filter;

  void reset() => state = NotificationFilter.unread;
}

/// keepAlive: markAllRead awaits the API; without keepAlive the autoDispose
/// notifier can be disposed mid-await and never update the feed listeners.
@Riverpod(keepAlive: true)
class NotificationActionController extends _$NotificationActionController {
  @override
  AsyncValue<String?> build() => const AsyncData(null);

  Future<NotificationDto?> markRead(int id) async {
    state = const AsyncLoading();
    final result = await ref.read(notificationRepositoryProvider).markRead(id);
    switch (result) {
      case Left(:final value):
        state = AsyncError(value, StackTrace.current);
        return null;
      case Right(:final value):
        ref.read(notificationsFeedProvider.notifier).applyMarkRead(value);
        final current = ref.read(notificationsUnreadCountProvider).value ?? 1;
        ref
            .read(notificationsUnreadCountProvider.notifier)
            .setCount(current - 1);
        state = const AsyncData(null);
        return value;
    }
  }

  Future<bool> markAllRead() async {
    state = const AsyncLoading();
    final result = await ref.read(notificationRepositoryProvider).markAllRead();
    switch (result) {
      case Left(:final value):
        state = AsyncError(value, StackTrace.current);
        return false;
      case Right():
        // 1) Patch local feed so Unread clears as soon as the API succeeds.
        ref.read(notificationsFeedProvider.notifier).applyMarkAllRead();
        ref.read(notificationsUnreadCountProvider.notifier).setCount(0);

        // 2) Re-fetch from server so UI matches DB before the loader hides.
        ref.invalidate(notificationsFeedProvider);
        ref.invalidate(notificationsUnreadCountProvider);
        try {
          await Future.wait([
            ref.read(notificationsFeedProvider.future),
            ref.read(notificationsUnreadCountProvider.future),
          ]);
        } catch (_) {
          // Keep the optimistic local state if refresh fails.
        }

        state = const AsyncData(null);
        return true;
    }
  }
}
