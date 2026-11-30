import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class TripsShell extends StatelessWidget {
  const TripsShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: navigationShell.goBranch,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.explore_outlined),
            selectedIcon: const Icon(Icons.explore),
            label: context.language.tripsDiscoverTab,
          ),
          NavigationDestination(
            icon: const Icon(Icons.luggage_outlined),
            selectedIcon: const Icon(Icons.luggage),
            label: context.language.tripsMyTripsTab,
          ),
        ],
      ),
    );
  }
}
