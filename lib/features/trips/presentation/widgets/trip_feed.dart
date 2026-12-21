import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/error_state.dart';
import 'package:ek_shathe_mobile/core/widgets/shimmer_loading.dart';
import 'package:ek_shathe_mobile/core/widgets/sliver_fill_center.dart';
import 'package:ek_shathe_mobile/core/widgets/trip_card.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/bookmark_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_page_header.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Scrollable soft-canvas page: tinted background, pull to refresh, and a
/// bottom inset that clears the raised create button of the nav bar.
class TripCanvas extends StatelessWidget {
  const TripCanvas({
    super.key,
    required this.slivers,
    this.onRefresh,
    this.bottomInset,
  });

  final List<Widget> slivers;
  final Future<void> Function()? onRefresh;
  final double? bottomInset;

  @override
  Widget build(BuildContext context) {
    final scroll = CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        ...slivers,
        SliverToBoxAdapter(
          // Includes the bottom nav's height on tab pages (extendBody).
          child: SizedBox(
            height:
                MediaQuery.paddingOf(context).bottom +
                (bottomInset ?? AppSize.spaceLg),
          ),
        ),
      ],
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Dark status bar icons on the light canvas.
      value: context.isDarkMode
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: context.pageBackground,
        body: onRefresh == null
            ? scroll
            : RefreshIndicator(
                edgeOffset: MediaQuery.paddingOf(context).top,
                onRefresh: onRefresh!,
                child: scroll,
              ),
      ),
    );
  }
}

/// Section title row ("Departing soon") with an optional trailing action.
class TripSectionHeader extends StatelessWidget {
  const TripSectionHeader({super.key, required this.title, this.action});

  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: tripPageGutter),
      child: SizedBox(
        height: 32.h,
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyle.titleMedium.copyWith(
                  fontWeight: FontWeight.w700,
                  color: context.brandAccent,
                ),
              ),
            ),
            ?action,
          ],
        ),
      ),
    );
  }
}

/// Slivers for an async trip list: shimmer, error, empty or cards.
List<Widget> tripFeedSlivers({
  required BuildContext context,
  required AsyncValue<List<TripDto>> trips,
  required Widget Function() emptyBuilder,
  required VoidCallback onRetry,
}) {
  final padding = EdgeInsets.symmetric(horizontal: tripPageGutter);
  final reloading = trips.isLoading && trips.hasValue;

  return [
    // Thin bar while re-querying so the list does not flash.
    SliverPadding(
      padding: padding,
      sliver: SliverToBoxAdapter(
        child: SizedBox(
          height: 3,
          child: reloading
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(color: context.brandAccent),
                )
              : null,
        ),
      ),
    ),
    SliverToBoxAdapter(child: SizedBox(height: AppSize.spaceSm)),
    ...trips.when(
      loading: () => [
        SliverPadding(
          padding: padding,
          sliver: SliverList.separated(
            itemCount: 3,
            separatorBuilder: (_, _) => SizedBox(height: AppSize.spaceMd),
            itemBuilder: (_, _) => ShimmerCard(height: 240.h),
          ),
        ),
      ],
      error: (error, _) => [
        SliverFillCenter(
          child: ErrorState(
            title: context.language.errorTitle,
            message: error is Failure
                ? error.toMessage(context)
                : context.language.errorUnexpected,
            onRetry: onRetry,
          ),
        ),
      ],
      data: (list) => list.isEmpty
          ? [SliverFillCenter(child: emptyBuilder())]
          : [
              SliverPadding(
                padding: padding,
                sliver: SliverList.separated(
                  itemCount: list.length,
                  separatorBuilder: (_, _) => SizedBox(height: AppSize.spaceMd),
                  itemBuilder: (_, index) =>
                      BookmarkableTripCard(trip: list[index], position: index),
                ),
              ),
            ],
    ),
  ];
}

/// [TripCard] wired to the bookmarks API and to trip details.
class BookmarkableTripCard extends ConsumerWidget {
  const BookmarkableTripCard({super.key, required this.trip, this.position});

  final TripDto trip;

  /// Index in the list; alternates the cover photo.
  final int? position;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isBookmarked = ref.watch(
      bookmarkedTripsProvider.select(
        (async) => async.value?.any((t) => t.id == trip.id) ?? false,
      ),
    );

    return TripCard(
      trip: trip,
      position: position,
      isBookmarked: isBookmarked,
      onBookmarkPressed: () async {
        final failure = await ref
            .read(bookmarkedTripsProvider.notifier)
            .toggle(trip);
        if (failure == null || !context.mounted) return;
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(failure.toMessage(context))));
      },
      onTap: () => context.push(AppRoutePaths.tripDetailPath(trip.id)),
    );
  }
}

/// Header button that opens Saved trips, with the bookmark count badge.
class BookmarksHeaderButton extends ConsumerWidget {
  const BookmarksHeaderButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(
      bookmarkedTripsProvider.select((async) => async.value?.length ?? 0),
    );

    return SquareIconButton(
      icon: count > 0 ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
      tooltip: context.language.bookmarksTitle,
      badgeCount: count,
      onPressed: () => context.push(AppRoutePaths.bookmarks),
    );
  }
}
