import 'dart:async';

import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/widgets/app_bottom_nav_bar.dart';
import 'package:ek_shathe_mobile/features/notifications/presentation/riverpod/notification_providers.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Branch indexes, in the order the shell routes declare them.
abstract final class TripsShellTab {
  static const discover = 0;
  static const myTrips = 1;
  static const profile = 2;
  static const notifications = 3;
}

class TripsShell extends ConsumerWidget {
  const TripsShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  void _onSelected(WidgetRef ref, int index) {
    unawaited(HapticFeedback.selectionClick());
    // Re-tapping the active tab pops it back to its first page.
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
    if (index == TripsShellTab.notifications) {
      ref.read(notificationFilterControllerProvider.notifier).reset();
      ref
        ..invalidate(notificationsFeedProvider)
        ..invalidate(notificationsUnreadCountProvider);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unread = ref.watch(notificationsUnreadCountProvider).value ?? 0;
    final language = context.language;

    return Scaffold(
      // Matches the pages so the area beside the raised button blends in.
      backgroundColor: context.pageBackground,
      // Pages scroll behind the nav bar and the raised button. The Scaffold
      // adds the nav's height to the pages' MediaQuery bottom padding, which
      // they use to keep their last item clear of it.
      extendBody: true,
      body: navigationShell,
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: navigationShell.currentIndex,
        onSelected: (index) => _onSelected(ref, index),
        // Create trip opens full screen above the shell, without the nav.
        onCenterPressed: () =>
            unawaited(context.push(AppRoutePaths.createTrip)),
        centerIcon: Icons.add_circle,
        centerTooltip: language.tripsCreateTitle,
        items: [
          AppNavItem(
            icon: Icons.explore_outlined,
            selectedIcon: Icons.explore_rounded,
            label: language.tripsDiscoverTab,
          ),
          AppNavItem(
            icon: Icons.luggage_outlined,
            selectedIcon: Icons.luggage_rounded,
            label: language.tripsMyTripsTab,
          ),
          AppNavItem(
            icon: Icons.person_outline_rounded,
            selectedIcon: Icons.person_rounded,
            label: language.profileTab,
          ),
          AppNavItem(
            icon: Icons.notifications_none_rounded,
            selectedIcon: Icons.notifications_rounded,
            label: language.notificationsTab,
            badgeCount: unread,
          ),
        ],
      ),
    );
  }
}
