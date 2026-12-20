import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/curved_app_bar.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_page_header.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Shared building blocks for the trip detail screens (trip, expenses,
/// expense, settlements): soft canvas, back + action header, a small eyebrow
/// line over a bold title, navy summary cards and grouped white cards.

/// `৳4,700` for whole amounts, `৳4,700.50` otherwise (poisha in).
String bdtCompact(String poisha) {
  final value = BigInt.tryParse(poisha) ?? BigInt.zero;
  final negative = value < BigInt.zero;
  final abs = negative ? -value : value;
  final whole = (abs ~/ BigInt.from(100)).toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
  final frac = (abs % BigInt.from(100)).toInt();
  final tail = frac == 0 ? '' : '.${frac.toString().padLeft(2, '0')}';
  return '${negative ? '-' : ''}৳$whole$tail';
}

/// Trip title, falling back to the destination.
String? tripDisplayName(TripDto? trip) {
  if (trip == null) return null;
  final title = trip.title?.trim();
  return (title?.isNotEmpty ?? false) ? title : trip.destination;
}

/// Scrollable detail page under the navy [CurvedAppBar] (back, centered
/// title, optional action).
///
/// With [barTitle] set, the bar shows that short label and [title] (with
/// [eyebrow]) is repeated large at the top of the content, e.g. "Expense" in
/// the bar over "Car rent". Without it, [title] goes in the bar and only the
/// [eyebrow] line (e.g. the trip name) sits above the content.
class DetailPage extends StatelessWidget {
  const DetailPage({
    super.key,
    required this.title,
    required this.children,
    this.barTitle,
    this.eyebrow,
    this.action,
    this.onRefresh,
    this.floatingActionButton,
  });

  final String title;
  final String? barTitle;
  final String? eyebrow;

  /// Button on the right of the bar, e.g. a [CurvedAppBarIconButton].
  final Widget? action;
  final List<Widget> children;
  final Future<void> Function()? onRefresh;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);
    final hasEyebrow = eyebrow != null && eyebrow!.isNotEmpty;
    final list = ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        tripPageGutter,
        AppSize.spaceLg,
        tripPageGutter,
        padding.bottom +
            (floatingActionButton == null ? AppSize.spaceLg : 88.h),
      ),
      children: [
        if (barTitle != null) ...[
          _DetailLargeTitle(title: title, eyebrow: eyebrow),
          SizedBox(height: AppSize.spaceXl),
        ] else if (hasEyebrow) ...[
          Text(
            eyebrow!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyle.headingSmall.copyWith(
              color: context.color.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: AppSize.spaceMd),
        ],
        ...children,
      ],
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: context.pageBackground,
        floatingActionButton: floatingActionButton,
        body: Column(
          children: [
            CurvedAppBar(
              title: barTitle ?? title,
              showBackButton: true,
              onBackPressed: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  Navigator.of(context).maybePop();
                }
              },
              actions: action == null ? null : [action!],
            ),
            Expanded(
              child: onRefresh == null
                  ? list
                  : RefreshIndicator(onRefresh: onRefresh!, child: list),
            ),
          ],
        ),
      ),
    );
  }
}

/// Eyebrow line (date, trip name) over the bold page title.
class _DetailLargeTitle extends StatelessWidget {
  const _DetailLargeTitle({required this.title, this.eyebrow});

  final String title;
  final String? eyebrow;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyle;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (eyebrow != null && eyebrow!.isNotEmpty) ...[
          Text(
            eyebrow!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textStyles.labelMedium.copyWith(
              color: context.color.textSecondary,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: AppSize.spaceXs),
        ],
        Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: textStyles.headlineMedium.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.6,
            height: 1.15,
            color: context.brandAccent,
          ),
        ),
      ],
    );
  }
}

/// Square back button for overlays (e.g. on top of the trip cover photo).
class DetailBackButton extends StatelessWidget {
  const DetailBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SquareIconButton(
      icon: Icons.arrow_back_ios_new_rounded,
      tooltip: MaterialLocalizations.of(context).backButtonTooltip,
      size: 40.r,
      onPressed: () {
        if (context.canPop()) {
          context.pop();
        } else {
          Navigator.of(context).maybePop();
        }
      },
    );
  }
}

/// Deep navy summary card (totals, amounts).
class NavyCard extends StatelessWidget {
  const NavyCard({super.key, required this.child, this.padding});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  /// Navy in both themes: it is the brand's "money" surface.
  static Color background(BuildContext context) => context.color.primary;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? EdgeInsets.all(AppSize.spaceLg),
      decoration: BoxDecoration(
        color: background(context),
        borderRadius: BorderRadius.circular(AppSize.radius),
        boxShadow: [
          BoxShadow(
            color: context.color.primary.withValues(alpha: 0.18),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }
}

/// Small white-on-navy label ("Total spent", "Amount").
class NavyLabel extends StatelessWidget {
  const NavyLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: context.textStyle.bodySmall.copyWith(
        color: Colors.white.withValues(alpha: 0.75),
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

/// Large white amount on a navy card; shrinks to fit.
class NavyAmount extends StatelessWidget {
  const NavyAmount(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: context.textStyle.headlineMedium.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
      ),
    );
  }
}

/// UPPERCASE section label between cards.
class DetailSectionLabel extends StatelessWidget {
  const DetailSectionLabel(this.text, {super.key, this.trailing});

  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: AppSize.spaceLg, bottom: AppSize.spaceSm),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text.toUpperCase(),
              style: context.textStyle.labelMedium.copyWith(
                color: context.color.textSecondary,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// White rounded card; rows are separated by hairlines.
class GroupCard extends StatelessWidget {
  const GroupCard({
    super.key,
    required this.children,
    this.dividerIndent = 0,
    this.padding,
  });

  final List<Widget> children;
  final double dividerIndent;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    return Material(
      color: context.raisedSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSize.radius),
        side: BorderSide(color: colors.outlineVariant.withValues(alpha: 0.4)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: padding ?? EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, child) in children.indexed) ...[
              if (i > 0)
                Divider(
                  height: 1,
                  thickness: 1,
                  indent: dividerIndent,
                  color: colors.outlineVariant.withValues(alpha: 0.4),
                ),
              child,
            ],
          ],
        ),
      ),
    );
  }
}

/// Rounded-square tinted icon.
class TintedIcon extends StatelessWidget {
  const TintedIcon({
    super.key,
    required this.icon,
    required this.color,
    this.size,
    this.background,
  });

  final IconData icon;
  final Color color;
  final double? size;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    final dimension = size ?? 40.r;
    return Container(
      width: dimension,
      height: dimension,
      decoration: BoxDecoration(
        color:
            background ??
            color.withValues(alpha: context.isDarkMode ? 0.2 : 0.12),
        borderRadius: BorderRadius.circular(AppSize.radius),
      ),
      child: Icon(icon, color: color, size: dimension * 0.5),
    );
  }
}

/// Small rounded tag ("You", "Paid", "Host", "Ongoing").
class DetailPill extends StatelessWidget {
  const DetailPill({
    super.key,
    required this.label,
    required this.color,
    this.icon,
    this.dot = false,
  });

  final String label;
  final Color color;
  final IconData? icon;

  /// Leading status dot instead of an icon.
  final bool dot;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: context.isDarkMode ? 0.2 : 0.12),
        borderRadius: BorderRadius.circular(AppSize.radius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dot) ...[
            Container(
              width: 6.r,
              height: 6.r,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            SizedBox(width: 5.w),
          ] else if (icon != null) ...[
            Icon(icon, size: 12.sp, color: color),
            SizedBox(width: 3.w),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textStyle.labelSmall.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Tinted info / status banner.
class DetailBanner extends StatelessWidget {
  const DetailBanner({
    super.key,
    required this.icon,
    required this.message,
    required this.color,
  });

  final IconData icon;
  final String message;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSize.spaceMd),
      decoration: BoxDecoration(
        color: color.withValues(alpha: context.isDarkMode ? 0.2 : 0.1),
        borderRadius: BorderRadius.circular(AppSize.radius),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18.sp, color: color),
          SizedBox(width: AppSize.spaceSm),
          Expanded(
            child: Text(
              message,
              style: context.textStyle.bodySmall.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Full-width 48px action button.
class DetailButton extends StatelessWidget {
  const DetailButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.color,
    this.busy = false,
    this.outlined = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  /// Fill (or outline/text) color; defaults to the navy accent.
  final Color? color;
  final bool busy;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final accent = color ?? context.brandAccent;
    final onAccent = color == null ? context.onBrandAccent : Colors.white;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSize.radius),
    );
    final fg = outlined ? accent : onAccent;
    final content = busy
        ? SizedBox.square(
            dimension: 18.r,
            child: CircularProgressIndicator(strokeWidth: 2, color: fg),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18.sp),
                SizedBox(width: AppSize.spaceSm),
              ],
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyle.labelLarge.copyWith(
                    fontWeight: FontWeight.w700,
                    color: fg,
                  ),
                ),
              ),
            ],
          );

    return SizedBox(
      width: double.infinity,
      height: AppSize.buttonHeight,
      child: outlined
          ? OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(
                foregroundColor: accent,
                side: BorderSide(color: accent.withValues(alpha: 0.5)),
                shape: shape,
              ),
              child: content,
            )
          : FilledButton(
              onPressed: onPressed,
              style: FilledButton.styleFrom(
                backgroundColor: accent,
                foregroundColor: onAccent,
                disabledBackgroundColor: accent.withValues(alpha: 0.4),
                disabledForegroundColor: onAccent.withValues(alpha: 0.8),
                shape: shape,
              ),
              child: content,
            ),
    );
  }
}
