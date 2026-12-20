import 'dart:async';

import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/widgets/empty_state.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/bookmark_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_feed.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_page_header.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_search_field.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MyTripsPage extends ConsumerWidget {
  const MyTripsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = context.language;
    final query = ref.watch(myTripsQueryProvider).trim();
    final tripsAsync = ref.watch(myTripsProvider);

    // Keep saved snapshots current with what the server just returned.
    ref.listen(myTripsProvider, (_, next) {
      if (next case AsyncData(:final value)) {
        ref.read(bookmarkedTripsProvider.notifier).syncSnapshots(value);
      }
    });

    return TripCanvas(
      onRefresh: () => ref.refresh(myTripsProvider.future),
      slivers: [
        SliverToBoxAdapter(
          child: TripPageHeader(
            eyebrow: language.myTripsEyebrow,
            title: language.tripsMyTripsTitle,
            trailing: const [BookmarksHeaderButton()],
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: AppSize.spaceLg)),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: tripPageGutter),
            child: TripSearchField(
              hintText: language.tripsMySearchHint,
              initialValue: ref.read(myTripsQueryProvider),
              onChanged: ref.read(myTripsQueryProvider.notifier).set,
            ),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: AppSize.spaceSm)),
        ...tripFeedSlivers(
          context: context,
          trips: tripsAsync,
          onRetry: () => ref.invalidate(myTripsProvider),
          emptyBuilder: () => query.isNotEmpty
              ? EmptyState(
                  icon: Icons.search_off,
                  title: language.tripsFilterNoResultsTitle,
                  subtitle: language.tripsMyFilterNoResultsBody,
                )
              : NoTripsEmptyState(
                  onCreateTrip: () =>
                      unawaited(context.push(AppRoutePaths.createTrip)),
                ),
        ),
      ],
    );
  }
}
