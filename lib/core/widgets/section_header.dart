import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Consistent section header for lists and detail pages.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTrailingTap,
    this.padding,
  });

  /// The section title.
  final String title;

  /// Optional subtitle below the title.
  final String? subtitle;

  /// Optional trailing widget (e.g., "See All" button).
  final Widget? trailing;

  /// Callback for trailing widget tap.
  final VoidCallback? onTrailingTap;

  /// Custom padding.
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;

    return Padding(
      padding: padding ??
          EdgeInsets.symmetric(
            horizontal: AppSize.spaceLg,
            vertical: AppSize.spaceMd,
          ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textStyles.titleMedium.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (subtitle != null) ...[
                  SizedBox(height: 2.h),
                  Text(
                    subtitle!,
                    style: textStyles.bodySmall.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null)
            trailing!
          else if (onTrailingTap != null)
            TextButton(
              onPressed: onTrailingTap,
              style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: AppSize.spaceSm),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text('See All'),
            ),
        ],
      ),
    );
  }
}

/// Section header with count badge.
class SectionHeaderWithCount extends StatelessWidget {
  const SectionHeaderWithCount({
    super.key,
    required this.title,
    required this.count,
    this.onSeeAll,
    this.padding,
  });

  final String title;
  final int count;
  final VoidCallback? onSeeAll;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;

    return SectionHeader(
      title: title,
      padding: padding,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 8.w,
              vertical: 2.h,
            ),
            decoration: BoxDecoration(
              color: colors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Text(
              count.toString(),
              style: textStyles.labelSmall.copyWith(
                color: colors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (onSeeAll != null) ...[
            SizedBox(width: AppSize.spaceSm),
            TextButton(
              onPressed: onSeeAll,
              style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: AppSize.spaceSm),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text('See All'),
            ),
          ],
        ],
      ),
    );
  }
}

/// Divider with section title.
class SectionDivider extends StatelessWidget {
  const SectionDivider({
    super.key,
    this.title,
    this.padding,
  });

  final String? title;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;

    if (title == null) {
      return Padding(
        padding: padding ?? EdgeInsets.symmetric(vertical: AppSize.spaceMd),
        child: const Divider(),
      );
    }

    return Padding(
      padding: padding ??
          EdgeInsets.symmetric(
            horizontal: AppSize.spaceLg,
            vertical: AppSize.spaceMd,
          ),
      child: Row(
        children: [
          const Expanded(child: Divider()),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSize.spaceMd),
            child: Text(
              title!,
              style: textStyles.labelSmall.copyWith(
                color: colors.textTertiary,
              ),
            ),
          ),
          const Expanded(child: Divider()),
        ],
      ),
    );
  }
}
