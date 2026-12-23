import 'dart:async';

import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_palette.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/empty_state.dart';
import 'package:ek_shathe_mobile/core/widgets/error_state.dart';
import 'package:ek_shathe_mobile/core/widgets/shimmer_loading.dart';
import 'package:ek_shathe_mobile/core/widgets/sliver_fill_center.dart';
import 'package:ek_shathe_mobile/features/notifications/data/models/notification_dto.dart';
import 'package:ek_shathe_mobile/features/notifications/presentation/riverpod/notification_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_feed.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_page_header.dart';
import 'package:flutter/services.dart';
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

class _NotificationsPageState extends ConsumerState<NotificationsPage> {
  bool _isMarkingAllRead = false;

  Future<void> _onMarkAllRead() async {
    if (_isMarkingAllRead) return;
    final unreadCount = ref.read(notificationsUnreadCountProvider).value ?? 0;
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

  Future<void> _refresh() async {
    ref
      ..invalidate(notificationsFeedProvider)
      ..invalidate(notificationsUnreadCountProvider);
    await ref.read(notificationsFeedProvider.future);
  }

  @override
  Widget build(BuildContext context) {
    final language = context.language;
    final filter = ref.watch(notificationFilterControllerProvider);
    final unreadCount = ref.watch(notificationsUnreadCountProvider).value ?? 0;
    final feedAsync = ref.watch(notificationsFeedProvider);

    return TripCanvas(
      onRefresh: _refresh,
      slivers: [
        SliverToBoxAdapter(
          child: TripPageHeader(
            title: language.notificationsTab,
            trailing: [
              _MarkAllReadButton(
                enabled: unreadCount > 0 && !_isMarkingAllRead,
                busy: _isMarkingAllRead,
                onPressed: () => unawaited(_onMarkAllRead()),
              ),
            ],
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: AppSize.spaceLg)),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: tripPageGutter),
            child: _FilterSegments(
              selected: filter,
              unreadCount: unreadCount,
              onChanged: ref
                  .read(notificationFilterControllerProvider.notifier)
                  .select,
            ),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: AppSize.spaceXs)),
        ..._feedSlivers(context, feedAsync, filter),
      ],
    );
  }

  List<Widget> _feedSlivers(
    BuildContext context,
    AsyncValue<List<NotificationDto>> feedAsync,
    NotificationFilter filter,
  ) {
    final language = context.language;

    // Prefer .value over .when so optimistic / refreshed lists are not
    // masked by skipLoadingOnRefresh keeping a stale data callback.
    final allItems = feedAsync.value;
    if (allItems == null) {
      if (feedAsync.hasError) {
        final error = feedAsync.error;
        return [
          SliverFillCenter(
            child: ErrorState(
              title: language.errorTitle,
              message: error is Failure
                  ? error.toMessage(context)
                  : language.errorUnexpected,
              onRetry: () => ref.invalidate(notificationsFeedProvider),
            ),
          ),
        ];
      }
      return const [
        SliverFillRemaining(child: ShimmerListTileList(itemCount: 6)),
      ];
    }

    final items = filter == NotificationFilter.unread
        ? allItems.where((n) => n.readAt == null).toList()
        : allItems;

    if (items.isEmpty) {
      return [
        SliverFillCenter(
          child: filter == NotificationFilter.unread
              ? EmptyState(
                  icon: Icons.notifications_none_outlined,
                  title: language.notificationsUnreadEmptyTitle,
                  subtitle: language.notificationsUnreadEmptySubtitle,
                )
              : EmptyState(
                  icon: Icons.notifications_none_outlined,
                  title: language.notificationsEmpty,
                ),
        ),
      ];
    }

    final groups = _groupByDay(items);
    return [
      for (final (label, group) in [
        (language.notificationsToday, groups.today),
        (language.notificationsYesterday, groups.yesterday),
        (language.notificationsEarlier, groups.earlier),
      ])
        if (group.isNotEmpty) ...[
          SliverToBoxAdapter(child: _SectionLabel(label)),
          SliverToBoxAdapter(child: _NotificationGroupCard(items: group)),
        ],
    ];
  }

  static ({
    List<NotificationDto> today,
    List<NotificationDto> yesterday,
    List<NotificationDto> earlier,
  })
  _groupByDay(List<NotificationDto> items) {
    final today = DateUtils.dateOnly(DateTime.now());
    final yesterday = DateTime(today.year, today.month, today.day - 1);
    final t = <NotificationDto>[];
    final y = <NotificationDto>[];
    final e = <NotificationDto>[];
    for (final n in items) {
      final created = n.createdAt;
      final day = created == null
          ? null
          : DateUtils.dateOnly(created.toLocal());
      if (day == today) {
        t.add(n);
      } else if (day == yesterday) {
        y.add(n);
      } else {
        e.add(n);
      }
    }
    return (today: t, yesterday: y, earlier: e);
  }
}

class _MarkAllReadButton extends StatelessWidget {
  const _MarkAllReadButton({
    required this.enabled,
    required this.onPressed,
    this.busy = false,
  });

  final bool enabled;
  final VoidCallback onPressed;

  /// Swaps the icon for a small spinner while the request runs.
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final radius = BorderRadius.circular(AppSize.radius);
    final fg = context.brandAccent;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: enabled || busy ? 1 : 0.45,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          border: Border.all(
            color: colors.outlineVariant.withValues(alpha: 0.35),
          ),
          boxShadow: [
            BoxShadow(
              color: colors.shadow.withValues(
                alpha: context.isDarkMode ? 0.25 : 0.05,
              ),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: context.raisedSurface,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: BorderSide(
              color: context.color.outlineVariant.withValues(alpha: 0.4),
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: enabled ? onPressed : null,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSize.spaceMd,
                vertical: 11.h,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox.square(
                    dimension: 16.sp,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 180),
                      child: busy
                          ? Padding(
                              key: const ValueKey('busy'),
                              padding: EdgeInsets.all(1.5.sp),
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: fg,
                                backgroundColor: fg.withValues(alpha: 0.15),
                              ),
                            )
                          : Icon(
                              Icons.done_all_rounded,
                              key: const ValueKey('idle'),
                              size: 16.sp,
                              color: fg,
                            ),
                    ),
                  ),
                  SizedBox(width: AppSize.spaceXs),
                  Text(
                    context.language.notificationsMarkAllRead,
                    style: context.textStyle.labelMedium.copyWith(
                      color: fg,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Two-segment Unread / All switch with an unread count badge.
class _FilterSegments extends StatelessWidget {
  const _FilterSegments({
    required this.selected,
    required this.unreadCount,
    required this.onChanged,
  });

  final NotificationFilter selected;
  final int unreadCount;
  final ValueChanged<NotificationFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    // Grey track around the white selected tab; the tab's corners shrink
    // by the same amount so the gap stays even.
    final inset = 5.r;
    final colors = context.color;
    final language = context.language;

    Widget segment(NotificationFilter value, String label, {int badge = 0}) {
      final isSelected = value == selected;
      final fg = isSelected ? context.brandAccent : colors.textSecondary;
      return Expanded(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            if (isSelected) return;
            unawaited(HapticFeedback.selectionClick());
            onChanged(value);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected
                  ? context.raisedSurface
                  : context.raisedSurface.withValues(alpha: 0),
              borderRadius: BorderRadius.circular(AppSize.radius - inset),
              boxShadow: [
                if (isSelected)
                  BoxShadow(
                    color: colors.shadow.withValues(alpha: 0.08),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: context.textStyle.labelLarge.copyWith(
                    color: fg,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                  ),
                ),
                if (badge > 0) ...[
                  SizedBox(width: 6.w),
                  Container(
                    constraints: BoxConstraints(minWidth: 18.r),
                    height: 18.r,
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: context.brandAccent,
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text(
                      badge > 99 ? '99+' : '$badge',
                      style: context.textStyle.labelSmall.copyWith(
                        color: context.onBrandAccent,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      height: 44.h,
      padding: EdgeInsets.all(inset),
      decoration: BoxDecoration(
        color: context.isDarkMode
            ? colors.surfaceContainerHigh
            : colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppSize.radius),
      ),
      child: Row(
        children: [
          segment(
            NotificationFilter.unread,
            language.notificationsUnreadTab,
            badge: unreadCount,
          ),
          segment(NotificationFilter.all, language.notificationsAllTab),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        tripPageGutter,
        AppSize.spaceLg,
        tripPageGutter,
        AppSize.spaceSm,
      ),
      child: Text(
        label.toUpperCase(),
        style: context.textStyle.labelMedium.copyWith(
          color: context.color.textSecondary,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

/// White rounded card holding one day's notifications.
class _NotificationGroupCard extends StatelessWidget {
  const _NotificationGroupCard({required this.items});

  final List<NotificationDto> items;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final radius = BorderRadius.circular(AppSize.radius);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: tripPageGutter),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: colors.shadow.withValues(
                alpha: context.isDarkMode ? 0.3 : 0.05,
              ),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: context.raisedSurface,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: BorderSide(
              color: context.color.outlineVariant.withValues(alpha: 0.4),
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (final (i, item) in items.indexed) ...[
                if (i > 0)
                  Divider(
                    height: 1,
                    thickness: 1,
                    indent: 64.w,
                    color: colors.outlineVariant.withValues(alpha: 0.35),
                  ),
                _NotificationTile(item: item),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Icon and tint for each backend notification type.
({IconData icon, Color fg, Color bg}) _visualFor(
  BuildContext context,
  String type,
) {
  final colors = context.color;
  final dark = context.isDarkMode;

  ({IconData icon, Color fg, Color bg}) tint(IconData icon, Color fg) =>
      (icon: icon, fg: fg, bg: fg.withValues(alpha: dark ? 0.2 : 0.1));

  final orange = dark ? AppPalette.accent : const Color(0xFFB8561C);

  return switch (type.toUpperCase()) {
    'EXPENSE_CREATED' => tint(Icons.receipt_long_outlined, orange),
    'TRIP_STARTED' => tint(Icons.flag_outlined, colors.success),
    'TRIP_STARTING_SOON' => tint(Icons.schedule_rounded, colors.info),
    'TRIP_SETTLING' => tint(
      Icons.account_balance_wallet_outlined,
      colors.warning,
    ),
    'TRIP_COMPLETED' => tint(Icons.task_alt_rounded, colors.success),
    'JOIN_REQUESTED' => tint(Icons.person_add_alt_outlined, colors.info),
    'JOIN_ACCEPTED' => tint(
      Icons.check_circle_outline_rounded,
      context.brandAccent,
    ),
    'JOIN_REJECTED' => tint(Icons.cancel_outlined, colors.error),
    'INVITATION_RECEIVED' => tint(Icons.mark_email_unread_outlined, orange),
    'INVITATION_ACCEPTED' => tint(Icons.how_to_reg_outlined, colors.success),
    'INVITATION_DECLINED' => tint(Icons.person_off_outlined, colors.error),
    'INVITATION_CANCELLED' => tint(
      Icons.cancel_schedule_send_outlined,
      colors.textSecondary,
    ),
    'PAYMENT_MARKED_PAID' ||
    'MARKED_PAID' => tint(Icons.payments_outlined, colors.tertiary),
    'PAYMENT_CONFIRMED' => tint(Icons.verified_outlined, colors.success),
    _ => tint(Icons.notifications_none_rounded, context.brandAccent),
  };
}

class _NotificationTile extends ConsumerWidget {
  const _NotificationTile({required this.item});

  final NotificationDto item;

  static String _timeAgo(DateTime? createdAt) {
    if (createdAt == null) return '';
    final diff = DateTime.now().difference(createdAt);
    if (diff.inMinutes < 1) return 'now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return DateFormat.MMMd().format(createdAt.toLocal());
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final unread = item.readAt == null;
    final visual = _visualFor(context, item.type);
    final time = _timeAgo(item.createdAt);

    return InkWell(
      onTap: () async {
        if (unread) {
          await ref
              .read(notificationActionControllerProvider.notifier)
              .markRead(item.id);
        }
        if (!context.mounted) return;
        unawaited(context.push(AppRoutePaths.tripDetailPath(item.tripId)));
      },
      child: Padding(
        padding: EdgeInsets.all(AppSize.spaceMd),
        child: Row(
          children: [
            Container(
              width: 40.r,
              height: 40.r,
              decoration: BoxDecoration(
                color: visual.bg,
                borderRadius: BorderRadius.circular(AppSize.radius),
              ),
              child: Icon(visual.icon, color: visual.fg, size: 20.sp),
            ),
            SizedBox(width: AppSize.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textStyles.bodyMedium.copyWith(
                      color: colors.textPrimary,
                      fontWeight: unread ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    time.isEmpty ? item.body : '${item.body} · $time',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textStyles.bodySmall.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: AppSize.spaceSm),
            AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: unread ? 1 : 0,
              child: Container(
                width: 8.r,
                height: 8.r,
                decoration: const BoxDecoration(
                  color: AppPalette.accent,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
