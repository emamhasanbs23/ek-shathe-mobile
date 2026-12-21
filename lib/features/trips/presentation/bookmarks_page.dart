import 'dart:async';

import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/curved_app_bar.dart';
import 'package:ek_shathe_mobile/core/widgets/empty_state.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/bookmark_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_feed.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_page_header.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The user's saved trips from the bookmarks API, newest first. Same navy
/// curved bar and spacing as the trip detail screens (expenses,
/// settlements).
class BookmarksPage extends ConsumerStatefulWidget {
  const BookmarksPage({super.key});

  @override
  ConsumerState<BookmarksPage> createState() => _BookmarksPageState();
}

class _BookmarksPageState extends ConsumerState<BookmarksPage> {
  @override
  void initState() {
    super.initState();
    // Reload on open so status and seats are current; the cached list stays
    // on screen meanwhile (thin progress bar).
    unawaited(
      Future.microtask(() {
        if (mounted) ref.invalidate(bookmarkedTripsProvider);
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final language = context.language;
    final tripsAsync = ref.watch(bookmarkedTripsProvider);
    final count = tripsAsync.value?.length ?? 0;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Light status icons over the navy bar.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: context.pageBackground,
        body: Column(
          children: [
            CurvedAppBar(
              title: language.bookmarksTitle,
              showBackButton: true,
              onBackPressed: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  Navigator.of(context).maybePop();
                }
              },
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => ref.refresh(bookmarkedTripsProvider.future),
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    // Count line, like the trip name line on Expenses.
                    if (count > 0)
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          tripPageGutter,
                          AppSize.spaceLg,
                          tripPageGutter,
                          AppSize.spaceXs,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: Text(
                            language.bookmarksCount(count),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textStyle.labelMedium.copyWith(
                              color: context.color.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      )
                    else
                      SliverToBoxAdapter(
                        child: SizedBox(height: AppSize.spaceLg),
                      ),
                    ...tripFeedSlivers(
                      context: context,
                      trips: tripsAsync,
                      onRetry: () => ref.invalidate(bookmarkedTripsProvider),
                      emptyBuilder: () => EmptyState(
                        icon: Icons.bookmark_border_rounded,
                        title: language.bookmarksEmptyTitle,
                        subtitle: language.bookmarksEmptyBody,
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
