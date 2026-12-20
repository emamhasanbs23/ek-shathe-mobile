import 'dart:async';
import 'dart:math' as math;

import 'package:ek_shathe_mobile/core/theme/app_palette.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Nav colors: a deep navy bar in both themes, white for the selected
/// item, muted white for the rest, and a white center action.
abstract final class _NavColors {
  static const Color bar = AppPalette.navBar;
  static const Color selected = Colors.white;
  static final Color unselected = Colors.white.withValues(alpha: 0.6);
  static final Color selectedPill = Colors.white.withValues(alpha: 0.12);
  static const Color action = AppPalette.accent;
  static const Color onAction = Colors.white;
  static const Color actionDisc = AppPalette.accent;
}

/// One side destination in [AppBottomNavBar].
class AppNavItem {
  const AppNavItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    this.badgeCount = 0,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final int badgeCount;
}

/// Bottom bar with a crisp top edge, a smooth notch in the middle and a
/// raised circular center action sitting in that notch.
///
/// [currentIndex] and [onSelected] index [items] only; the center button is
/// an action, not a tab, and calls [onCenterPressed]. The items are split
/// evenly around it.
///
/// The widget is taller than the bar itself (the button rises above it), so
/// put it in `Scaffold.bottomNavigationBar`; the space beside the button is
/// transparent.
class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onSelected,
    required this.onCenterPressed,
    required this.centerIcon,
    required this.centerTooltip,
  });

  /// Space above the icons, inside the bar.
  static const double _itemsTop = 12;

  /// Height of the icon + label row.
  static const double _itemsHeight = 60;

  /// Least space below the labels. On phones with a home indicator the
  /// safe-area inset is used instead, trimmed so the gap above the
  /// indicator roughly matches the gap above the icons.
  static const double _itemsBottomMin = 12;
  static const double _homeIndicatorTrim = 8;
  static const double _buttonSize = 70;
  static const double _notchGap = 12;

  /// How far the button's center sits above the bar's top edge; negative
  /// sinks it below the edge, deeper into the notch.
  static const double _buttonRise = -2;
  static const double _shadowRoom = 8;
  static const double _lift = _buttonRise + _buttonSize / 2 + _shadowRoom;

  final List<AppNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onSelected;
  final VoidCallback onCenterPressed;
  final IconData centerIcon;
  final String centerTooltip;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final bottomPad = math.max(
      bottomInset - _homeIndicatorTrim,
      _itemsBottomMin,
    );
    final half = items.length ~/ 2;
    const notchRadius = _buttonSize / 2 + _notchGap;

    Widget item(int i) {
      return Expanded(
        child: _NavItem(
          item: items[i],
          selected: i == currentIndex,
          onTap: () => onSelected(i),
        ),
      );
    }

    return SizedBox(
      height: _lift + _itemsTop + _itemsHeight + bottomPad,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cx = constraints.maxWidth / 2;
          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _NavBarPainter(
                    barTop: _lift,
                    notchCenter: const Offset(0, _lift - _buttonRise),
                    notchRadius: notchRadius,
                    fill: _NavColors.bar,
                    // The navy bar nearly matches a dark page, so the edge
                    // gets a faint light hairline there.
                    border: context.isDarkMode
                        ? Colors.white.withValues(alpha: 0.08)
                        : null,
                    shadow: colors.shadow.withValues(
                      alpha: context.isDarkMode ? 0.40 : 0.22,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: _lift + _itemsTop,
                left: AppSize.spaceXs,
                right: AppSize.spaceXs,
                height: _itemsHeight,
                child: Row(
                  children: [
                    for (var i = 0; i < half; i++) item(i),
                    const SizedBox(width: notchRadius * 2 + 8),
                    for (var i = half; i < items.length; i++) item(i),
                  ],
                ),
              ),
              Positioned(
                top: _shadowRoom,
                left: cx - _buttonSize / 2,
                child: _CenterButton(
                  size: _buttonSize,
                  icon: centerIcon,
                  tooltip: centerTooltip,
                  onPressed: onCenterPressed,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CenterButton extends StatefulWidget {
  const _CenterButton({
    required this.size,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final double size;
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  State<_CenterButton> createState() => _CenterButtonState();
}

class _CenterButtonState extends State<_CenterButton> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final isDark = context.isDarkMode;

    return Tooltip(
      message: widget.tooltip,
      child: Semantics(
        button: true,
        label: widget.tooltip,
        excludeSemantics: true,
        child: GestureDetector(
          onTapDown: (_) => _setPressed(true),
          onTapCancel: () => _setPressed(false),
          onTapUp: (_) => _setPressed(false),
          onTap: () {
            unawaited(HapticFeedback.mediumImpact());
            widget.onPressed();
          },
          child: AnimatedScale(
            scale: _pressed ? 0.92 : 1,
            duration: const Duration(milliseconds: 140),
            curve: Curves.easeOut,
            // A white disc with a soft shadow and the navy icon.
            child: Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _NavColors.actionDisc,
                boxShadow: [
                  // Kept tight and centered so the gap to the notch reads
                  // the same width all the way around.
                  BoxShadow(
                    color: colors.shadow.withValues(alpha: isDark ? 0.5 : 0.22),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                  BoxShadow(
                    color: colors.shadow.withValues(alpha: isDark ? 0.3 : 0.1),
                    blurRadius: 16,
                    spreadRadius: -2,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Orange behind the icon so the cut-out plus stays orange.
                  Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(
                      color: _NavColors.action,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Icon(widget.icon, color: _NavColors.onAction, size: 34),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final AppNavItem item;
  final bool selected;
  final VoidCallback onTap;

  static const _duration = Duration(milliseconds: 260);

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyle;
    final fg = selected ? _NavColors.selected : _NavColors.unselected;
    final pill = _NavColors.selectedPill;
    final count = item.badgeCount;

    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      excludeSemantics: true,
      child: InkResponse(
        onTap: onTap,
        radius: 36,
        splashColor: Colors.white.withValues(alpha: 0.10),
        highlightColor: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // A soft pill sits behind the selected icon.
            AnimatedContainer(
              duration: _duration,
              curve: Curves.easeOutCubic,
              width: selected ? 56 : 40,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? pill : pill.withValues(alpha: 0),
                borderRadius: BorderRadius.circular(16),
              ),
              child: _CountBadge(
                count: count,
                child: AnimatedSwitcher(
                  duration: _duration,
                  transitionBuilder: (child, animation) => ScaleTransition(
                    scale: Tween<double>(begin: 0.7, end: 1).animate(animation),
                    child: FadeTransition(opacity: animation, child: child),
                  ),
                  child: Icon(
                    selected ? item.selectedIcon : item.icon,
                    key: ValueKey(selected),
                    color: fg,
                    size: 24.sp,
                  ),
                ),
              ),
            ),
            SizedBox(height: AppSize.spaceXs),
            AnimatedDefaultTextStyle(
              duration: _duration,
              style: textStyles.labelMedium.copyWith(
                color: fg,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
              ),
              child: Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Paints the bar: a flat top edge with a smooth circular notch centered
/// horizontally, a soft upward shadow, and an optional hairline along the
/// top edge.
class _NavBarPainter extends CustomPainter {
  _NavBarPainter({
    required this.barTop,
    required this.notchCenter,
    required this.notchRadius,
    required this.fill,
    required this.border,
    required this.shadow,
  });

  final double barTop;

  /// Only `dy` is used; the notch is always centered horizontally.
  final Offset notchCenter;
  final double notchRadius;
  final Color fill;
  final Color? border;
  final Color shadow;

  /// Radius of the rounded corners where the flat edge turns into the
  /// notch. Each corner is a true circular fillet tangent to both the edge
  /// and the notch, so the gap around the button stays even.
  static const double _cornerRadius = 16;

  Path _topEdge(Size size) {
    final cx = size.width / 2;
    final cy = notchCenter.dy;
    final r = notchRadius;
    const f = _cornerRadius;

    // Fillet circle: lies inside the bar, just under the edge (center at
    // barTop + f), and touches the notch circle from outside (center
    // distance r + f).
    final fy = barTop + f;
    final dx = math.sqrt(
      math.max(0, (r + f) * (r + f) - (fy - cy) * (fy - cy)),
    );

    // Where each fillet meets the edge, and where it meets the notch.
    final edgeLeft = Offset(cx - dx, barTop);
    final edgeRight = Offset(cx + dx, barTop);
    final t = r / (r + f);
    final notchLeft = Offset(cx - dx * t, cy + (fy - cy) * t);
    final notchRight = Offset(cx + dx * t, notchLeft.dy);

    return Path()
      ..moveTo(0, barTop)
      ..lineTo(edgeLeft.dx, barTop)
      ..arcToPoint(notchLeft, radius: const Radius.circular(f))
      ..arcToPoint(
        notchRight,
        radius: Radius.circular(r),
        clockwise: false,
        // The notch wraps past its widest point when the joins sit above
        // its center.
        largeArc: notchLeft.dy < cy,
      )
      ..arcToPoint(edgeRight, radius: const Radius.circular(f))
      ..lineTo(size.width, barTop);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final edge = _topEdge(size);
    final body = Path.from(edge)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    // A wide, faint shadow for lift plus a tight one that keeps the edge
    // (and the notch) crisp against a same-colored page.
    canvas
      ..drawPath(
        body.shift(const Offset(0, -3)),
        Paint()
          ..color = shadow
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 14),
      )
      ..drawPath(
        body.shift(const Offset(0, -0.5)),
        Paint()
          ..color = shadow.withValues(alpha: shadow.a * 0.6)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
      )
      ..drawPath(body, Paint()..color = fill);

    final border = this.border;
    if (border != null) {
      canvas.drawPath(
        edge,
        Paint()
          ..color = border
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..isAntiAlias = true,
      );
    }
  }

  @override
  bool shouldRepaint(_NavBarPainter old) =>
      old.barTop != barTop ||
      old.notchCenter != notchCenter ||
      old.notchRadius != notchRadius ||
      old.fill != fill ||
      old.border != border ||
      old.shadow != shadow;
}

/// Orange count on the top-right of a nav icon. A circle for one digit,
/// a pill for more, with the number centered in it.
class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count, required this.child});

  final int count;
  final Widget child;

  static const double _size = 18;

  @override
  Widget build(BuildContext context) {
    if (count <= 0) return child;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          top: -6,
          right: -10,
          child: Container(
            constraints: const BoxConstraints(
              minWidth: _size,
              minHeight: _size,
              maxHeight: _size,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 5),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _NavColors.action,
              borderRadius: BorderRadius.circular(_size / 2),
            ),
            // Roboto digits sit a touch high in their line box; nudge them
            // down so the ink is centered in the circle.
            child: Transform.translate(
              offset: const Offset(0, 0.5),
              child: Text(
                count > 99 ? '99+' : '$count',
                textAlign: TextAlign.center,
                // Tight line box so the digits sit in the middle, not on a
                // baseline with extra space below.
                textHeightBehavior: const TextHeightBehavior(
                  applyHeightToFirstAscent: false,
                  applyHeightToLastDescent: false,
                ),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  height: 1,
                  fontWeight: FontWeight.w700,
                  leadingDistribution: TextLeadingDistribution.even,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
