import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Animated shimmer effect for skeleton loading states.
class ShimmerLoading extends StatefulWidget {
  const ShimmerLoading({
    super.key,
    required this.child,
    this.baseColor,
    this.highlightColor,
  });

  final Widget child;
  final Color? baseColor;
  final Color? highlightColor;

  @override
  State<ShimmerLoading> createState() => _ShimmerLoadingState();
}

class _ShimmerLoadingState extends State<ShimmerLoading>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
    _animation = Tween<double>(begin: -2, end: 2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final baseColor =
        widget.baseColor ?? context.color.surfaceContainerHighest;
    final highlightColor =
        widget.highlightColor ?? context.color.surfaceContainerLow;

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                baseColor,
                highlightColor,
                baseColor,
              ],
              stops: [
                0.0,
                0.5 + _animation.value * 0.25,
                1.0,
              ],
              transform: _SlidingGradientTransform(_animation.value),
            ).createShader(bounds);
          },
          blendMode: BlendMode.srcATop,
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

class _SlidingGradientTransform extends GradientTransform {
  const _SlidingGradientTransform(this.slidePercent);

  final double slidePercent;

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(bounds.width * slidePercent, 0.0, 0.0);
  }
}

/// Shimmer placeholder box for loading states.
class ShimmerBox extends StatelessWidget {
  const ShimmerBox({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius,
  });

  final double width;
  final double height;
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: context.color.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(borderRadius ?? AppSize.radiusSm),
      ),
    );
  }
}

/// Shimmer card skeleton for card-based loading states.
class ShimmerCard extends StatelessWidget {
  const ShimmerCard({super.key, this.height});

  final double? height;

  @override
  Widget build(BuildContext context) {
    return ShimmerLoading(
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(AppSize.spaceLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ShimmerBox(width: 48.w, height: 48.h, borderRadius: 24.r),
                  SizedBox(width: AppSize.spaceMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ShimmerBox(width: 120.w, height: 16.h),
                        SizedBox(height: AppSize.spaceSm),
                        ShimmerBox(width: 80.w, height: 12.h),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppSize.spaceLg),
              ShimmerBox(width: double.infinity, height: 14.h),
              SizedBox(height: AppSize.spaceSm),
              ShimmerBox(width: 200.w, height: 14.h),
            ],
          ),
        ),
      ),
    );
  }
}

/// Shimmer list tile skeleton for list-based loading states.
class ShimmerListTile extends StatelessWidget {
  const ShimmerListTile({super.key, this.hasLeading = true});

  final bool hasLeading;

  @override
  Widget build(BuildContext context) {
    return ShimmerLoading(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSize.spaceLg,
          vertical: AppSize.spaceMd,
        ),
        child: Row(
          children: [
            if (hasLeading) ...[
              ShimmerBox(width: 40.w, height: 40.h, borderRadius: 20.r),
              SizedBox(width: AppSize.spaceMd),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShimmerBox(width: 150.w, height: 16.h),
                  SizedBox(height: AppSize.spaceSm),
                  ShimmerBox(width: 100.w, height: 12.h),
                ],
              ),
            ),
            ShimmerBox(width: 60.w, height: 24.h),
          ],
        ),
      ),
    );
  }
}

/// Builds a list of shimmer cards for loading state.
class ShimmerCardList extends StatelessWidget {
  const ShimmerCardList({super.key, this.itemCount = 5, this.padding});

  final int itemCount;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: padding ?? AppSize.pagePadding,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: itemCount,
      separatorBuilder: (_, __) => SizedBox(height: AppSize.spaceMd),
      itemBuilder: (_, __) => const ShimmerCard(),
    );
  }
}

/// Builds a list of shimmer list tiles for loading state.
class ShimmerListTileList extends StatelessWidget {
  const ShimmerListTileList({
    super.key,
    this.itemCount = 8,
    this.hasLeading = true,
  });

  final int itemCount;
  final bool hasLeading;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: itemCount,
      itemBuilder: (_, __) => ShimmerListTile(hasLeading: hasLeading),
    );
  }
}
