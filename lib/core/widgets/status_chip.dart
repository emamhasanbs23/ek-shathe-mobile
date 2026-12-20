import 'package:ek_shathe_mobile/core/theme/app_colors.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Trip status values for color coding.
enum TripStatus { open, started, settling, completed, cancelled }

/// Color-coded status badge for trip and other statuses.
class StatusChip extends StatelessWidget {
  const StatusChip({
    super.key,
    required this.label,
    required this.status,
    this.icon,
    this.compact = false,
  });

  /// Creates a status chip from a trip status string.
  factory StatusChip.fromString(String status, {bool compact = false}) {
    final tripStatus = TripStatus.values.firstWhere(
      (s) => s.name.toUpperCase() == status.toUpperCase(),
      orElse: () => TripStatus.open,
    );
    return StatusChip(
      label: _getLabel(tripStatus),
      status: tripStatus,
      icon: _getIcon(tripStatus),
      compact: compact,
    );
  }

  final String label;
  final TripStatus status;
  final IconData? icon;
  final bool compact;

  static String _getLabel(TripStatus status) {
    switch (status) {
      case TripStatus.open:
        return 'Open';
      case TripStatus.started:
        return 'Started';
      case TripStatus.settling:
        return 'Settling';
      case TripStatus.completed:
        return 'Completed';
      case TripStatus.cancelled:
        return 'Cancelled';
    }
  }

  static IconData _getIcon(TripStatus status) {
    switch (status) {
      case TripStatus.open:
        return Icons.lock_open_outlined;
      case TripStatus.started:
        return Icons.play_arrow_outlined;
      case TripStatus.settling:
        return Icons.payments_outlined;
      case TripStatus.completed:
        return Icons.check_circle_outline;
      case TripStatus.cancelled:
        return Icons.cancel_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;

    final (backgroundColor, foregroundColor) = _getColors(colors);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8.w : 12.w,
        vertical: compact ? 4.h : 6.h,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppSize.radius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null && !compact) ...[
            Icon(icon, size: 14.sp, color: foregroundColor),
            SizedBox(width: 4.w),
          ],
          Text(
            label,
            style: (compact ? textStyles.labelSmall : textStyles.labelMedium)
                .copyWith(color: foregroundColor, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  (Color, Color) _getColors(AppColors colors) {
    switch (status) {
      case TripStatus.open:
        return (colors.infoContainer, colors.onInfoContainer);
      case TripStatus.started:
        return (colors.successContainer, colors.onSuccessContainer);
      case TripStatus.settling:
        return (colors.warningContainer, colors.onWarningContainer);
      case TripStatus.completed:
        return (colors.surfaceContainerHigh, colors.textSecondary);
      case TripStatus.cancelled:
        return (colors.errorContainer, colors.onErrorContainer);
    }
  }
}

/// Balance status chip for settlement pages.
class BalanceChip extends StatelessWidget {
  const BalanceChip({
    super.key,
    required this.amount,
    required this.currencySymbol,
    this.compact = false,
  });

  final double amount;
  final String currencySymbol;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;

    final isPositive = amount > 0;
    final isZero = amount == 0;

    final Color backgroundColor;
    final Color foregroundColor;
    final String prefix;

    if (isZero) {
      backgroundColor = colors.surfaceContainerHigh;
      foregroundColor = colors.textSecondary;
      prefix = '';
    } else if (isPositive) {
      backgroundColor = colors.successContainer;
      foregroundColor = colors.onSuccessContainer;
      prefix = '+';
    } else {
      backgroundColor = colors.errorContainer;
      foregroundColor = colors.onErrorContainer;
      prefix = '';
    }

    final formattedAmount = amount.abs().toStringAsFixed(2);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8.w : 12.w,
        vertical: compact ? 4.h : 6.h,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppSize.radius),
      ),
      child: Text(
        '$prefix$currencySymbol$formattedAmount',
        style: (compact ? textStyles.labelSmall : textStyles.labelMedium)
            .copyWith(color: foregroundColor, fontWeight: FontWeight.w600),
      ),
    );
  }
}

/// Generic colored chip for custom status displays.
class ColoredChip extends StatelessWidget {
  const ColoredChip({
    super.key,
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    this.icon,
    this.compact = false,
  });

  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final IconData? icon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyle;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8.w : 12.w,
        vertical: compact ? 4.h : 6.h,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppSize.radius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: compact ? 12.sp : 14.sp, color: foregroundColor),
            SizedBox(width: 4.w),
          ],
          Text(
            label,
            style: (compact ? textStyles.labelSmall : textStyles.labelMedium)
                .copyWith(color: foregroundColor, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
