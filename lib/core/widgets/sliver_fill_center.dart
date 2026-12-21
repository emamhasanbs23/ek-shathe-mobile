import 'dart:math' as math;

import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:material_ui/material_ui.dart';

/// Centres [child] (an empty or error state) in the visible space left
/// below the slivers above it.
///
/// Unlike `SliverFillRemaining`, it leaves room for the bottom spacer that
/// scroll pages add after their content (bottom nav + gap), so the page
/// doesn't become scrollable and the child sits in the middle of what the
/// user sees instead of lower, behind the nav bar.
class SliverFillCenter extends StatelessWidget {
  const SliverFillCenter({required this.child, this.bottomReserve, super.key});

  final Widget child;

  /// Space the page keeps after its content. Defaults to the bottom spacer
  /// used by `TripCanvas` and the Saved page: safe-area/nav inset + spaceLg.
  final double? bottomReserve;

  @override
  Widget build(BuildContext context) {
    final reserve =
        bottomReserve ?? MediaQuery.paddingOf(context).bottom + AppSize.spaceLg;

    return SliverLayoutBuilder(
      builder: (context, constraints) {
        final available =
            constraints.viewportMainAxisExtent -
            constraints.precedingScrollExtent -
            reserve;
        return SliverToBoxAdapter(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: math.max(0, available)),
            // Grows past the space (and scrolls) only if the child is taller.
            child: Center(child: child),
          ),
        );
      },
    );
  }
}
