import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/decorative_rings.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Modern curved app bar with gradient background and faint decorative
/// rings.
///
/// Usage:
/// ```dart
/// Scaffold(
///   body: Column(
///     children: [
///       CurvedAppBar(title: 'My Title'),
///       Expanded(child: content),
///     ],
///   ),
/// )
/// ```
class CurvedAppBar extends StatelessWidget {
  const CurvedAppBar({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.showBackButton = false,
    this.onBackPressed,
    this.centerTitle = true,
    this.height,
  });

  final String title;
  final Widget? leading;
  final List<Widget>? actions;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final bool centerTitle;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final statusBarHeight = MediaQuery.of(context).padding.top;
    final appBarHeight = height ?? 60.h;

    return Container(
      height: appBarHeight + statusBarHeight,
      // Keeps the rings inside the rounded bar (the shadow still shows).
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colors.primary, colors.primary.withValues(alpha: 0.85)],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(16.r),
          bottomRight: Radius.circular(16.r),
        ),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          const Positioned.fill(child: HeaderRings(onDark: true)),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSize.spaceMd),
              child: Row(
                children: [
                  // Leading widget or back button
                  if (showBackButton)
                    _AppBarIconButton(
                      icon: Icons.arrow_back_ios_new,
                      onPressed:
                          onBackPressed ?? () => Navigator.of(context).pop(),
                    )
                  else if (leading != null)
                    leading!
                  else
                    SizedBox(width: 40.w),

                  // Title
                  Expanded(
                    child: centerTitle
                        ? Center(
                            child: Text(
                              title,
                              style: textStyles.titleLarge.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          )
                        : Padding(
                            padding: EdgeInsets.only(left: AppSize.spaceMd),
                            child: Text(
                              title,
                              style: textStyles.titleLarge.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                  ),

                  // Actions
                  if (actions != null && actions!.isNotEmpty)
                    Row(mainAxisSize: MainAxisSize.min, children: actions!)
                  else
                    SizedBox(width: 40.w),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Styled icon button for the curved app bar.
class _AppBarIconButton extends StatelessWidget {
  const _AppBarIconButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppSize.radius),
        child: Container(
          width: 40.w,
          height: 40.h,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(AppSize.radius),
          ),
          child: Icon(icon, color: Colors.white, size: 20.sp),
        ),
      ),
    );
  }
}

/// Public icon button for use in actions list.
class CurvedAppBarIconButton extends StatelessWidget {
  const CurvedAppBarIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.iconColor,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;

  /// Icon color; white by default (e.g. a soft red for delete).
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final button = Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppSize.radius),
        child: Container(
          width: 40.w,
          height: 40.h,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(AppSize.radius),
          ),
          child: Icon(
            icon,
            color: (iconColor ?? Colors.white).withValues(
              alpha: onPressed == null ? 0.4 : 1,
            ),
            size: 20.sp,
          ),
        ),
      ),
    );

    if (tooltip != null) {
      return Tooltip(message: tooltip!, child: button);
    }
    return button;
  }
}

/// A scaffold helper that wraps content with the curved app bar.
class CurvedAppBarScaffold extends StatelessWidget {
  const CurvedAppBarScaffold({
    super.key,
    required this.title,
    required this.body,
    this.leading,
    this.actions,
    this.showBackButton = false,
    this.onBackPressed,
    this.centerTitle = true,
    this.floatingActionButton,
    this.backgroundColor,
  });

  final String title;
  final Widget body;
  final Widget? leading;
  final List<Widget>? actions;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final bool centerTitle;
  final Widget? floatingActionButton;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;

    return Scaffold(
      backgroundColor: backgroundColor ?? colors.surface,
      floatingActionButton: floatingActionButton,
      body: Column(
        children: [
          CurvedAppBar(
            title: title,
            leading: leading,
            actions: actions,
            showBackButton: showBackButton,
            onBackPressed: onBackPressed,
            centerTitle: centerTitle,
          ),
          Expanded(child: body),
        ],
      ),
    );
  }
}
