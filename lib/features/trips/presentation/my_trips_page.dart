import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_list_tile.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MyTripsPage extends ConsumerWidget {
  const MyTripsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tripsAsync = ref.watch(myTripsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.language.tripsMyTripsTitle),
        actions: [
          IconButton(
            tooltip: context.language.logoutAction,
            onPressed: () async {
              await ref.read(logoutControllerProvider)();
              if (context.mounted) context.go(AppRoutePaths.login);
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppRoutePaths.createTrip),
        tooltip: context.language.tripsCreateTitle,
        child: const Icon(Icons.add),
      ),
      body: tripsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: AppSize.pagePadding,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  error is Failure
                      ? error.toMessage(context)
                      : context.language.errorUnexpected,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: AppSize.spaceMd),
                ElevatedButton(
                  onPressed: () => ref.invalidate(myTripsProvider),
                  child: Text(context.language.tripsRetry),
                ),
              ],
            ),
          ),
        ),
        data: (trips) {
          if (trips.isEmpty) {
            return Center(
              child: Padding(
                padding: AppSize.pagePadding,
                child: Text(
                  context.language.tripsMyTripsEmpty,
                  textAlign: TextAlign.center,
                  style: context.textStyle.bodyMedium.copyWith(
                    color: context.color.textSecondary,
                  ),
                ),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(myTripsProvider),
            child: ListView.separated(
              padding: EdgeInsets.only(
                top: AppSize.spaceSm,
                bottom: AppSize.spaceXl,
              ),
              itemCount: trips.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final trip = trips[index];
                return TripListTile(
                  trip: trip,
                  onTap: () => context.push(
                    AppRoutePaths.tripDetailPath(trip.id),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
