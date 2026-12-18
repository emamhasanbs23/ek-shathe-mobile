import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'dart:async';

import 'package:ek_shathe_mobile/core/widgets/app_loading_indicator.dart';
import 'package:ek_shathe_mobile/core/widgets/curved_app_bar.dart';
import 'package:ek_shathe_mobile/core/widgets/empty_state.dart';
import 'package:ek_shathe_mobile/core/widgets/error_state.dart';
import 'package:ek_shathe_mobile/core/widgets/shimmer_loading.dart';
import 'package:ek_shathe_mobile/features/notifications/data/models/notification_dto.dart';
import 'package:ek_shathe_mobile/features/notifications/presentation/riverpod/notification_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsPage extends ConsumerStatefulWidget {
  const NotificationsPage({super.key});

  @override
  ConsumerState<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends ConsumerState<NotificationsPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  bool _isMarkingAllRead = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: NotificationFilter.values.length,
      initialIndex: ref.read(notificationFilterControllerProvider).index,
      vsync: this,
    )..addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;
    ref
        .read(notificationFilterControllerProvider.notifier)
        .select(NotificationFilter.values[_tabController.index]);
  }

  Future<void> _onMarkAllRead() async {
    if (_isMarkingAllRead) return;
    final unreadCount =
        ref.read(notificationsUnreadCountProvider).value ?? 0;
    if (unreadCount == 0) return;

    setState(() => _isMarkingAllRead = true);
    try {
      await ref
          .read(notificationActionControllerProvider.notifier)
          .markAllRead();
    } finally {
      if (mounted) setState(() => _isMarkingAllRead = false);
    }
  }

  @override
  void dispose() {
    _tabController
      ..removeListener(_onTabChanged)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // The page stays mounted inside the shell's IndexedStack, so keep the
    // TabController in step when the shell resets the filter to "Unread".
    ref.listen(notificationFilterControllerProvider, (_, next) {
      if (_tabController.index != next.index) {
        _tabController.animateTo(next.index);
      }
    });

    final unreadCount = ref.watch(notificationsUnreadCountProvider).value ?? 0;
    final colors = context.color;

    return CurvedAppBarScaffold(
      title: context.language.notificationsTitle,
      actions: [
        CurvedAppBarIconButton(
          icon: Icons.done_all,
          tooltip: context.language.notificationsMarkAllRead,
          onPressed: () {
            if (unreadCount == 0 || _isMarkingAllRead) return;
            unawaited(_onMarkAllRead());
          },
        ),
      ],
      body: Stack(
        children: [
          Column(
            children: [
              Material(
                color: colors.surface,
                child: TabBar(
                  controller: _tabController,
                  tabs: [
                    Tab(
                      text: unreadCount > 0
                          ? '${context.language.notificationsUnreadTab} '
                              '(${unreadCount > 99 ? '99+' : unreadCount})'
                          : context.language.notificationsUnreadTab,
                    ),
                    Tab(text: context.language.notificationsAllTab),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: const [
                    _NotificationsList(filter: NotificationFilter.unread),
                    _NotificationsList(filter: NotificationFilter.all),
                  ],
                ),
              ),
            ],
          ),
          if (_isMarkingAllRead) const LoadingOverlay(),
        ],
      ),
    );
  }
}

class _NotificationsList extends ConsumerWidget {
  const _NotificationsList({required this.filter});

  final NotificationFilter filter;

  Future<void> _refresh(WidgetRef ref) async {
    ref
      ..invalidate(notificationsFeedProvider)
      ..invalidate(notificationsUnreadCountProvider);
    await ref.read(notificationsFeedProvider.future);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feedAsync = ref.watch(notificationsFeedProvider);
    final colors = context.color;

    // Prefer .value over .when so optimistic / refreshed lists are not
    // masked by skipLoadingOnRefresh keeping a stale data callback.
    final allItems = feedAsync.value;
    if (allItems == null) {
      if (feedAsync.hasError) {
        final error = feedAsync.error;
        return ErrorState(
          title: context.language.errorTitle,
          message: error is Failure
              ? error.toMessage(context)
              : context.language.errorUnexpected,
          onRetry: () => ref.invalidate(notificationsFeedProvider),
        );
      }
      return const ShimmerListTileList(itemCount: 8);
    }

    final items = filter == NotificationFilter.unread
        ? allItems.where((n) => n.readAt == null).toList()
        : allItems;

    if (items.isEmpty) {
      final empty = filter == NotificationFilter.unread
          ? EmptyState(
              icon: Icons.notifications_none_outlined,
              title: context.language.notificationsUnreadEmptyTitle,
              subtitle: context.language.notificationsUnreadEmptySubtitle,
            )
          : EmptyState(
              icon: Icons.notifications_none_outlined,
              title: context.language.notificationsEmpty,
            );

      // Keep pull-to-refresh available on an empty list.
      return RefreshIndicator(
        onRefresh: () => _refresh(ref),
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: SizedBox(
              height: constraints.maxHeight,
              child: empty,
            ),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => _refresh(ref),
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(vertical: AppSize.spaceSm),
        itemCount: items.length,
        separatorBuilder: (_, _) => Divider(
          height: 1,
          indent: AppSize.spaceLg + 40.w,
          color: colors.outlineVariant,
        ),
        itemBuilder: (context, index) =>
            _NotificationTile(item: items[index]),
      ),
    );
  }
}

class _NotificationTile extends ConsumerWidget {
  const _NotificationTile({required this.item});

  final NotificationDto item;

  String _formatTimestamp(DateTime? createdAt) {
    if (createdAt == null) return '';

    final now = DateTime.now();
    final diff = now.difference(createdAt);

    if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    } else if (diff.inDays < 7) {
      return '${diff.inDays}d ago';
    } else {
      return DateFormat.MMMd().format(createdAt);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final unread = item.readAt == null;

    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: AppSize.spaceLg,
        vertical: AppSize.spaceXs,
      ),
      color: unread
          ? colors.primaryContainer.withValues(alpha: 0.15)
          : colors.surfaceContainerLow,
      child: InkWell(
        onTap: () async {
          if (unread) {
            await ref
                .read(notificationActionControllerProvider.notifier)
                .markRead(item.id);
          }
          if (!context.mounted) return;
          context.push(AppRoutePaths.tripDetailPath(item.tripId));
        },
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.all(AppSize.spaceMd),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon
              Container(
                padding: EdgeInsets.all(10.sp),
                decoration: BoxDecoration(
                  color: unread
                      ? colors.primaryContainer
                      : colors.surfaceContainerHigh,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  unread
                      ? Icons.notifications_active
                      : Icons.notifications_outlined,
                  size: 20.sp,
                  color: unread ? colors.onPrimaryContainer : colors.icon,
                ),
              ),

              SizedBox(width: AppSize.spaceMd),

              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.title,
                            style: textStyles.titleSmall.copyWith(
                              color: colors.textPrimary,
                              fontWeight:
                                  unread ? FontWeight.w600 : FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (item.createdAt != null) ...[
                          SizedBox(width: AppSize.spaceSm),
                          Text(
                            _formatTimestamp(item.createdAt),
                            style: textStyles.labelSmall.copyWith(
                              color: colors.textTertiary,
                            ),
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: AppSize.spaceXs),
                    Text(
                      item.body,
                      style: textStyles.bodySmall.copyWith(
                        color: colors.textSecondary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              // Unread indicator
              if (unread) ...[
                SizedBox(width: AppSize.spaceSm),
                Container(
                  width: 8.sp,
                  height: 8.sp,
                  decoration: BoxDecoration(
                    color: colors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
