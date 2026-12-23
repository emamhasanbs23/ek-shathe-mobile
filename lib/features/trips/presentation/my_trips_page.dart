import 'dart:async';

import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/curved_app_bar.dart';
import 'package:ek_shathe_mobile/core/widgets/empty_state.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/bookmark_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_feed.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_page_header.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_search_field.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Every trip the user is in, opened from "See all" on Home: ones they
/// created or joined, in any state (open, started, completed, cancelled),
/// newest first, with search.
class MyTripsPage extends ConsumerWidget {
  const MyTripsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = context.language;
    final query = ref.watch(myTripsQueryProvider).trim();
    final tripsAsync = ref.watch(myTripsProvider);
    final count = tripsAsync.value?.length;

    // Keep saved snapshots current with what the server just returned.
    ref.listen(myTripsProvider, (_, next) {
      if (next case AsyncData(:final value)) {
        ref.read(bookmarkedTripsProvider.notifier).syncSnapshots(value);
      }
    });

    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Light status icons over the navy bar.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: context.pageBackground,
        body: Column(
          children: [
            CurvedAppBar(
              title: language.tripsMyTripsTitle,
              showBackButton: true,
              onBackPressed: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go(AppRoutePaths.home);
                }
              },
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => ref.refresh(myTripsProvider.future),
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        tripPageGutter,
                        AppSize.spaceLg,
                        tripPageGutter,
                        AppSize.spaceXs,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: TripSearchField(
                          hintText: language.tripsMySearchHint,
                          initialValue: ref.read(myTripsQueryProvider),
                          onChanged: ref
                              .read(myTripsQueryProvider.notifier)
                              .set,
                        ),
                      ),
                    ),
                    if (count != null && count > 0)
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          tripPageGutter,
                          AppSize.spaceSm,
                          tripPageGutter,
                          0,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: Text(
                            language.myTripsAllCount(count),
                            style: context.textStyle.labelMedium.copyWith(
                              color: context.color.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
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
                              onCreateTrip: () => unawaited(
                                context.push(AppRoutePaths.createTrip),
                              ),
                            ),
                    ),
                    SliverToBoxAdapter(
                      child: SizedBox(
                        height:
                            MediaQuery.paddingOf(context).bottom +
                            AppSize.spaceLg,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
