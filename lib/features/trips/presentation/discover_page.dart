import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/widgets/empty_state.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/bookmark_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/discover_filter_bar.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_feed.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_page_header.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class DiscoverPage extends ConsumerWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = context.language;
    final filter = ref.watch(discoverFilterProvider);
    final filterNotifier = ref.read(discoverFilterProvider.notifier);
    final tripsAsync = ref.watch(discoverTripsProvider);

    // Keep saved snapshots current with what the server just returned.
    ref.listen(discoverTripsProvider, (_, next) {
      if (next case AsyncData(:final value)) {
        ref.read(bookmarkedTripsProvider.notifier).syncSnapshots(value);
      }
    });

    // "Departing soon": earliest start first.
    final sorted = tripsAsync.whenData(
      (trips) => [...trips]..sort(_byStartDate),
    );
    final resultCount = tripsAsync.hasValue && !tripsAsync.isLoading
        ? tripsAsync.requireValue.length
        : null;

    return TripCanvas(
      onRefresh: () => ref.refresh(discoverTripsProvider.future),
      slivers: [
        SliverToBoxAdapter(
          child: TripPageHeader(
            eyebrow: language.discoverEyebrow,
            title: language.discoverHeadline,
            trailing: const [BookmarksHeaderButton()],
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: AppSize.spaceLg)),
        SliverToBoxAdapter(
          child: DiscoverFilterBar(
            filter: filter,
            onQueryChanged: filterNotifier.setQuery,
            onRangeChanged: filterNotifier.setRange,
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: AppSize.spaceLg)),
        SliverToBoxAdapter(
          child: TripSectionHeader(
            title: filter.isActive && resultCount != null
                ? language.tripsResultCount(resultCount)
                : language.discoverDepartingSoon,
            action: filter.isActive
                ? TextButton(
                    onPressed: filterNotifier.clear,
                    style: TextButton.styleFrom(
                      foregroundColor: context.brandAccent,
                      textStyle: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    child: Text(language.tripsFiltersClearAll),
                  )
                : null,
          ),
        ),
        ...tripFeedSlivers(
          context: context,
          trips: sorted,
          onRetry: () => ref.invalidate(discoverTripsProvider),
          emptyBuilder: () => filter.isActive
              ? EmptyState(
                  icon: Icons.search_off,
                  title: language.tripsFilterNoResultsTitle,
                  subtitle: language.tripsFilterNoResultsBody,
                )
              : const NoTripsEmptyState(isDiscover: true),
        ),
      ],
    );
  }

  static int _byStartDate(TripDto a, TripDto b) =>
      a.startDate.compareTo(b.startDate);
}
