import 'package:ek_shathe_mobile/core/theme/app_palette.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// A thick, faint circle outline used as background decoration (sign-in
/// screens, page headers).
class DecorativeRing extends StatelessWidget {
  const DecorativeRing({required this.size, required this.color, super.key});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 28.r),
      ),
    );
  }
}

/// The header ring pattern: a large ring off the top right and a warm accent
/// ring lower right, plus a small one at the left. Fills its parent; the
/// parent should clip (rings run past its edges).
///
/// [onDark] picks white tints for navy bars instead of navy tints for white
/// panels.
class HeaderRings extends StatelessWidget {
  const HeaderRings({this.onDark = false, super.key});

  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final base = onDark ? Colors.white : AppPalette.brand;

    return IgnorePointer(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -110.r,
            right: 40.r,
            child: DecorativeRing(
              size: 240.r,
              color: base.withValues(alpha: onDark ? 0.06 : 0.035),
            ),
          ),
          Positioned(
            bottom: -150.r,
            right: -90.r,
            child: DecorativeRing(
              size: 260.r,
              color: AppPalette.accent.withValues(alpha: onDark ? 0.14 : 0.07),
            ),
          ),
          Positioned(
            bottom: -70.r,
            left: -60.r,
            child: DecorativeRing(
              size: 140.r,
              color: base.withValues(alpha: onDark ? 0.05 : 0.025),
            ),
          ),
        ],
      ),
    );
  }
}
