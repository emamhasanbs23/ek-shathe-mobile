import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/widgets/curved_app_bar.dart';
import 'package:ek_shathe_mobile/core/widgets/empty_state.dart';
import 'package:ek_shathe_mobile/core/widgets/error_state.dart';
import 'package:ek_shathe_mobile/core/widgets/shimmer_loading.dart';
import 'package:ek_shathe_mobile/core/widgets/trip_card.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class DiscoverPage extends ConsumerWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tripsAsync = ref.watch(discoverTripsProvider);

    return CurvedAppBarScaffold(
      title: context.language.tripsDiscoverTitle,
      body: tripsAsync.when(
        loading: () => const ShimmerCardList(itemCount: 5),
        error: (error, _) => ErrorState(
          title: context.language.errorTitle,
          message: error is Failure
              ? error.toMessage(context)
              : context.language.errorUnexpected,
          onRetry: () => ref.invalidate(discoverTripsProvider),
        ),
        data: (trips) {
          if (trips.isEmpty) {
            return const NoTripsEmptyState(isDiscover: true);
          }

          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(discoverTripsProvider),
            child: ListView.separated(
              padding: AppSize.pagePadding,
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
