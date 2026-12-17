import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/widgets/curved_app_bar.dart';
import 'package:ek_shathe_mobile/core/widgets/empty_state.dart';
import 'package:ek_shathe_mobile/core/widgets/error_state.dart';
import 'package:ek_shathe_mobile/core/widgets/shimmer_loading.dart';
import 'package:ek_shathe_mobile/core/widgets/trip_card.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MyTripsPage extends ConsumerWidget {
  const MyTripsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tripsAsync = ref.watch(myTripsProvider);

    return CurvedAppBarScaffold(
      title: context.language.tripsMyTripsTitle,
      actions: [
        CurvedAppBarIconButton(
          tooltip: context.language.logoutAction,
          onPressed: () async {
            await ref.read(logoutControllerProvider)();
            if (context.mounted) context.go(AppRoutePaths.login);
          },
          icon: Icons.logout,
        ),
      ],
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoutePaths.createTrip),
        icon: const Icon(Icons.add),
        label: Text(context.language.tripsCreateTitle),
      ),
      body: tripsAsync.when(
        loading: () => const ShimmerCardList(itemCount: 5),
        error: (error, _) => ErrorState(
          title: context.language.errorTitle,
          message: error is Failure
              ? error.toMessage(context)
              : context.language.errorUnexpected,
          onRetry: () => ref.invalidate(myTripsProvider),
        ),
        data: (trips) {
          if (trips.isEmpty) {
            return NoTripsEmptyState(
              onCreateTrip: () => context.push(AppRoutePaths.createTrip),
            );
          }

          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(myTripsProvider),
            child: ListView.separated(
              padding: EdgeInsets.only(
                left: AppSize.spaceLg,
                right: AppSize.spaceLg,
                top: AppSize.spaceMd,
                bottom: 80.h, // Space for FAB
              ),
              itemCount: trips.length,
              separatorBuilder: (_, __) => SizedBox(height: AppSize.spaceMd),
              itemBuilder: (context, index) {
                final trip = trips[index];
                return TripCard(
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
