import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/features/notifications/data/models/notification_dto.dart';
import 'package:ek_shathe_mobile/features/notifications/presentation/riverpod/notification_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsPage extends ConsumerWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final feedAsync = ref.watch(notificationsFeedProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.language.notificationsTitle),
        actions: [
          TextButton(
            onPressed: () async {
              await ref
                  .read(notificationActionControllerProvider.notifier)
                  .markAllRead();
            },
            child: Text(context.language.notificationsMarkAllRead),
          ),
        ],
      ),
      body: feedAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: AppSize.pagePadding,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  error is Failure
                      ? error.toMessage(context)
                      : context.language.errorUnexpected,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: AppSize.spaceMd),
                ElevatedButton(
                  onPressed: () => ref.invalidate(notificationsFeedProvider),
                  child: Text(context.language.tripsRetry),
                ),
              ],
            ),
          ),
        ),
        data: (items) {
          if (items.isEmpty) {
            return Center(
              child: Padding(
                padding: AppSize.pagePadding,
                child: Text(
                  context.language.notificationsEmpty,
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(notificationsFeedProvider);
              ref.invalidate(notificationsUnreadCountProvider);
              await ref.read(notificationsFeedProvider.future);
            },
            child: ListView.separated(
              padding: AppSize.pagePadding,
              itemCount: items.length,
              separatorBuilder: (_, _) => SizedBox(height: AppSize.spaceSm),
              itemBuilder: (context, index) {
                final item = items[index];
                return _NotificationTile(item: item);
              },
            ),
          );
        },
      ),
    );
  }
}

class _NotificationTile extends ConsumerWidget {
  const _NotificationTile({required this.item});

  final NotificationDto item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unread = item.readAt == null;
    final titleStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: unread ? FontWeight.w700 : FontWeight.w500,
        );
    final bodyStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: context.color.textSecondary,
        );

    return InkWell(
      onTap: () async {
        if (unread) {
          await ref
              .read(notificationActionControllerProvider.notifier)
              .markRead(item.id);
        }
        if (!context.mounted) return;
        context.push(AppRoutePaths.tripDetailPath(item.tripId));
      },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSize.spaceSm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              unread
                  ? Icons.notifications_active
                  : Icons.notifications_none,
              color: unread ? context.color.primary : context.color.icon,
            ),
            SizedBox(width: AppSize.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: titleStyle),
                  SizedBox(height: AppSize.spaceXs),
                  Text(item.body, style: bodyStyle),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
