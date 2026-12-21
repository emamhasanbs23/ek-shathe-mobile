import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/app_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Illustrated empty state widget with icon, title, subtitle, and optional action.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
    this.iconColor,
    this.compact = false,
  });

  /// The icon to display.
  final IconData icon;

  /// The main title text.
  final String title;

  /// Optional subtitle text.
  final String? subtitle;

  /// Optional action button label.
  final String? actionLabel;

  /// Optional action button callback.
  final VoidCallback? onAction;

  /// Optional custom icon color.
  final Color? iconColor;

  /// Whether to use a compact layout.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSize.space3xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(compact ? 16.sp : 24.sp),
              decoration: BoxDecoration(
                color: colors.surfaceContainerHigh,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: compact ? 40.sp : 56.sp,
                color: iconColor ?? colors.icon,
              ),
            ),
            SizedBox(height: compact ? AppSize.spaceLg : AppSize.space2xl),
            Text(
              title,
              style: compact
                  ? textStyles.titleMedium.copyWith(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w600,
                    )
                  : textStyles.titleLarge.copyWith(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
              textAlign: TextAlign.center,
            ),
            if (subtitle != null) ...[
              SizedBox(height: AppSize.spaceSm),
              Text(
                subtitle!,
                style: textStyles.bodyMedium.copyWith(
                  color: colors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            // if (actionLabel != null && onAction != null) ...[
            //   SizedBox(height: compact ? AppSize.spaceLg : AppSize.space2xl),
            //   AppButton(
            //     label: actionLabel!,
            //     expand: false,
            //     onPressed: onAction,
            //   ),
            // ],
          ],
        ),
      ),
    );
  }
}

/// Pre-configured empty state for "No trips" scenario.
class NoTripsEmptyState extends StatelessWidget {
  const NoTripsEmptyState({
    super.key,
    this.onCreateTrip,
    this.isDiscover = false,
  });

  final VoidCallback? onCreateTrip;
  final bool isDiscover;

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.luggage_outlined,
      title: isDiscover ? 'No trips available' : 'No trips yet',
      subtitle: isDiscover
          ? 'Check back later for new trips to discover'
          : 'Create your first trip to get started',
      actionLabel: isDiscover ? null : 'Create Trip',
      onAction: onCreateTrip,
    );
  }
}

/// Pre-configured empty state for "No expenses" scenario.
class NoExpensesEmptyState extends StatelessWidget {
  const NoExpensesEmptyState({super.key, this.onAddExpense});

  final VoidCallback? onAddExpense;

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.receipt_long_outlined,
      title: 'No expenses yet',
      subtitle: 'Add your first expense to start tracking',
      actionLabel: 'Add Expense',
      onAction: onAddExpense,
    );
  }
}

/// Pre-configured empty state for "No notifications" scenario.
class NoNotificationsEmptyState extends StatelessWidget {
  const NoNotificationsEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.notifications_none_outlined,
      title: 'All caught up!',
      subtitle: 'You have no new notifications',
    );
  }
}

/// Pre-configured empty state for search results.
class NoSearchResultsEmptyState extends StatelessWidget {
  const NoSearchResultsEmptyState({super.key, this.query});

  final String? query;

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.search_off_outlined,
      title: 'No results found',
      subtitle: query != null
          ? 'No matches for "$query"'
          : 'Try adjusting your search',
      compact: true,
    );
  }
}
