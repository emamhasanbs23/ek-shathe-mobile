// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(notificationApi)
final notificationApiProvider = NotificationApiProvider._();

final class NotificationApiProvider
    extends
        $FunctionalProvider<NotificationApi, NotificationApi, NotificationApi>
    with $Provider<NotificationApi> {
  NotificationApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationApiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationApiHash();

  @$internal
  @override
  $ProviderElement<NotificationApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NotificationApi create(Ref ref) {
    return notificationApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationApi>(value),
    );
  }
}

String _$notificationApiHash() => r'eb2cbd11e8f5a5dcb0047bf6f8d990c7f7a22427';

@ProviderFor(notificationRepository)
final notificationRepositoryProvider = NotificationRepositoryProvider._();

final class NotificationRepositoryProvider
    extends
        $FunctionalProvider<
          NotificationRepository,
          NotificationRepository,
          NotificationRepository
        >
    with $Provider<NotificationRepository> {
  NotificationRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationRepositoryHash();

  @$internal
  @override
  $ProviderElement<NotificationRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NotificationRepository create(Ref ref) {
    return notificationRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationRepository>(value),
    );
  }
}

String _$notificationRepositoryHash() =>
    r'88d10640acee74f71dbd64f40a8b29fe9cbfb35d';

@ProviderFor(NotificationsFeed)
final notificationsFeedProvider = NotificationsFeedProvider._();

final class NotificationsFeedProvider
    extends $AsyncNotifierProvider<NotificationsFeed, List<NotificationDto>> {
  NotificationsFeedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationsFeedProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationsFeedHash();

  @$internal
  @override
  NotificationsFeed create() => NotificationsFeed();
}

String _$notificationsFeedHash() => r'abf577f3694b77eff3610e24561a43c84e3eabf6';

abstract class _$NotificationsFeed
    extends $AsyncNotifier<List<NotificationDto>> {
  FutureOr<List<NotificationDto>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<NotificationDto>>, List<NotificationDto>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<NotificationDto>>,
                List<NotificationDto>
              >,
              AsyncValue<List<NotificationDto>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(NotificationsUnreadCount)
final notificationsUnreadCountProvider = NotificationsUnreadCountProvider._();

final class NotificationsUnreadCountProvider
    extends $AsyncNotifierProvider<NotificationsUnreadCount, int> {
  NotificationsUnreadCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationsUnreadCountProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationsUnreadCountHash();

  @$internal
  @override
  NotificationsUnreadCount create() => NotificationsUnreadCount();
}

String _$notificationsUnreadCountHash() =>
    r'63be2ab5afbd66268354adeb695d42a9f5be817e';

abstract class _$NotificationsUnreadCount extends $AsyncNotifier<int> {
  FutureOr<int> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<int>, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<int>, int>,
              AsyncValue<int>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Selected tab on the notifications screen. Defaults to
/// [NotificationFilter.unread] and is reset to it each time the user enters
/// the screen from the bottom nav.

@ProviderFor(NotificationFilterController)
final notificationFilterControllerProvider =
    NotificationFilterControllerProvider._();

/// Selected tab on the notifications screen. Defaults to
/// [NotificationFilter.unread] and is reset to it each time the user enters
/// the screen from the bottom nav.
final class NotificationFilterControllerProvider
    extends
        $NotifierProvider<NotificationFilterController, NotificationFilter> {
  /// Selected tab on the notifications screen. Defaults to
  /// [NotificationFilter.unread] and is reset to it each time the user enters
  /// the screen from the bottom nav.
  NotificationFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationFilterControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationFilterControllerHash();

  @$internal
  @override
  NotificationFilterController create() => NotificationFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationFilter>(value),
    );
  }
}

String _$notificationFilterControllerHash() =>
    r'4c3860ef23a1ef5a1abc7f43a823175b10f26653';

/// Selected tab on the notifications screen. Defaults to
/// [NotificationFilter.unread] and is reset to it each time the user enters
/// the screen from the bottom nav.

abstract class _$NotificationFilterController
    extends $Notifier<NotificationFilter> {
  NotificationFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NotificationFilter, NotificationFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NotificationFilter, NotificationFilter>,
              NotificationFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// keepAlive: markAllRead awaits the API; without keepAlive the autoDispose
/// notifier can be disposed mid-await and never update the feed listeners.

@ProviderFor(NotificationActionController)
final notificationActionControllerProvider =
    NotificationActionControllerProvider._();

/// keepAlive: markAllRead awaits the API; without keepAlive the autoDispose
/// notifier can be disposed mid-await and never update the feed listeners.
final class NotificationActionControllerProvider
    extends
        $NotifierProvider<NotificationActionController, AsyncValue<String?>> {
  /// keepAlive: markAllRead awaits the API; without keepAlive the autoDispose
  /// notifier can be disposed mid-await and never update the feed listeners.
  NotificationActionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationActionControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationActionControllerHash();

  @$internal
  @override
  NotificationActionController create() => NotificationActionController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<String?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<String?>>(value),
    );
  }
}

String _$notificationActionControllerHash() =>
    r'84737f46bf52375bb95a48f8e0f6aa811c00fe8d';

/// keepAlive: markAllRead awaits the API; without keepAlive the autoDispose
/// notifier can be disposed mid-await and never update the feed listeners.

abstract class _$NotificationActionController
    extends $Notifier<AsyncValue<String?>> {
  AsyncValue<String?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<String?>, AsyncValue<String?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<String?>, AsyncValue<String?>>,
              AsyncValue<String?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
