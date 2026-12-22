import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/decorative_rings.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Horizontal inset shared by the soft-canvas trip screens.
double get tripPageGutter => AppSize.spaceLg;

/// Large left-aligned page header: optional small eyebrow line above a bold
/// headline, with optional leading/trailing square buttons. Sits on a white
/// panel with rounded bottom corners, faint decorative rings, a light grey
/// border and a soft shadow.
/// Includes the top safe area.
class TripPageHeader extends StatelessWidget {
  const TripPageHeader({
    super.key,
    required this.title,
    this.eyebrow,
    this.leading,
    this.trailing = const [],
  });

  final String title;
  final String? eyebrow;
  final Widget? leading;
  final List<Widget> trailing;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final topInset = MediaQuery.paddingOf(context).top;

    final radius = BorderRadius.vertical(bottom: Radius.circular(20.r));

    return Container(
      clipBehavior: Clip.antiAlias,
      // Drawn on top so the rings never cover it. Uniform so it can follow
      // the rounded corners; the top edge sits under the status bar.
      foregroundDecoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.5)),
      ),
      decoration: BoxDecoration(
        color: context.raisedSurface,
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: colors.shadow.withValues(
              alpha: context.isDarkMode ? 0.3 : 0.08,
            ),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned.fill(child: HeaderRings(onDark: context.isDarkMode)),
          Padding(
            padding: EdgeInsets.fromLTRB(
              tripPageGutter,
              topInset + AppSize.spaceMd,
              tripPageGutter,
              AppSize.spaceLg,
            ),
            child: Row(
              children: [
                if (leading != null) ...[
                  leading!,
                  SizedBox(width: AppSize.spaceMd),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (eyebrow != null)
                        Text(
                          eyebrow!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textStyles.bodyLarge.copyWith(
                            color: colors.textSecondary,
                          ),
                        ),
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textStyles.titleLarge.copyWith(
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.3,
                          color: context.brandAccent,
                        ),
                      ),
                    ],
                  ),
                ),
                for (final action in trailing) ...[
                  SizedBox(width: AppSize.spaceSm),
                  action,
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Rounded-square icon button used in the page header and beside the search
/// field. [filled] uses the navy accent; otherwise a raised white tile.
class SquareIconButton extends StatelessWidget {
  const SquareIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.tooltip,
    this.filled = false,
    this.badgeCount = 0,
    this.size,
    this.iconColor,
    this.borderColor,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final String tooltip;
  final bool filled;

  /// Shows a small count badge on the top-right corner when above zero.
  final int badgeCount;
  final double? size;

  /// Overrides the icon color (e.g. grey to match the search field).
  final Color? iconColor;

  /// Overrides the outline color of the unfilled button.
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final dimension = size ?? 44.r;
    final radius = BorderRadius.circular(AppSize.radius);
    final background = filled ? context.brandAccent : context.raisedSurface;
    final foreground =
        iconColor ?? (filled ? context.onBrandAccent : context.brandAccent);

    final tile = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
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
      // The outline lives on the Material's shape so its fill doesn't cover
      // it.
      child: Material(
        color: background,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: filled
              ? BorderSide.none
              : BorderSide(
                  color:
                      borderColor ??
                      colors.outlineVariant.withValues(alpha: 0.4),
                ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox.square(
            dimension: dimension,
            child: Icon(icon, color: foreground, size: 20.sp),
          ),
        ),
      ),
    );

    return Tooltip(
      message: tooltip,
      child: badgeCount <= 0
          ? tile
          : Stack(
              clipBehavior: Clip.none,
              children: [
                tile,
                Positioned(
                  top: -5.r,
                  right: -5.r,
                  child: _CountBadge(count: badgeCount),
                ),
              ],
            ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      transitionBuilder: (child, animation) =>
          ScaleTransition(scale: animation, child: child),
      child: Container(
        key: ValueKey(count),
        constraints: BoxConstraints(minWidth: 18.r, minHeight: 18.r),
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: context.brandAccent,
          borderRadius: BorderRadius.circular(99),
          border: Border.all(color: context.raisedSurface, width: 2),
        ),
        child: Text(
          count > 99 ? '99+' : '$count',
          style: context.textStyle.labelSmall.copyWith(
            color: context.onBrandAccent,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}
