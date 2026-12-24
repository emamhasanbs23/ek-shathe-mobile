import 'dart:async';

import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/widgets/empty_state.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/profiles/presentation/riverpod/profile_providers.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/bookmark_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/home_greeting.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/profile_avatar_button.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_feed.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_page_header.dart';
import 'package:ek_shathe_mobile/features/weather/presentation/riverpod/weather_providers.dart';
import 'package:ek_shathe_mobile/features/weather/presentation/widgets/weather_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Home tab: a time-of-day greeting, the local weather, then up to two of
/// the user's open trips, soonest first, with "See all" opening My trips.
class HomeTabPage extends ConsumerWidget {
  const HomeTabPage({super.key});

  /// Open trips shown on Home; the rest are on the My trips screen.
  static const maxOpenTrips = 2;

  /// Open trips organized by [userId], soonest first, at most
  /// [maxOpenTrips]. Trips the user only joined stay on the My trips screen.
  static List<TripDto> openTripsOf(List<TripDto> trips, {int? userId}) {
    final open = [
      for (final trip in trips)
        if (trip.status == 'OPEN' && trip.organizerId == userId) trip,
    ]..sort((a, b) => a.startDate.compareTo(b.startDate));
    return open.take(maxOpenTrips).toList();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = context.language;
    final languageCode = Localizations.localeOf(context).languageCode;
    final tripsAsync = ref.watch(homeTripsProvider);
    final hasAnyTrips = tripsAsync.value?.isNotEmpty ?? false;

    // Name and photo come from the profile API; fall back to the session
    // user's name while it loads.
    final profile = ref.watch(myProfileProvider).value;
    final user = ref.watch(currentUserProvider).value;
    final fullName = profile?.name ?? user?.displayName ?? user?.username;
    final firstName = firstNameOf(fullName);

    // Keep saved snapshots current with what the server just returned.
    ref.listen(homeTripsProvider, (_, next) {
      if (next case AsyncData(:final value)) {
        ref.read(bookmarkedTripsProvider.notifier).syncSnapshots(value);
      }
    });

    void openMyTrips() => unawaited(context.push(AppRoutePaths.myTrips));

    return TripCanvas(
      onRefresh: () {
        ref.invalidate(currentWeatherProvider(languageCode));
        return ref.refresh(homeTripsProvider.future);
      },
      slivers: [
        SliverToBoxAdapter(
          child: TripPageHeader(
            eyebrow: timeOfDayGreeting(language, DateTime.now()),
            title: firstName ?? language.homeTitleFallback,
            leading: ProfileAvatarButton(
              name: fullName,
              imageUrl: profile?.avatarUrl,
            ),
            trailing: const [BookmarksHeaderButton()],
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: AppSize.spaceMd)),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: tripPageGutter),
            child: const WeatherCard(),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: AppSize.spaceMd)),
        SliverToBoxAdapter(
          child: TripSectionHeader(
            title: language.homeUpcomingTripsTitle,
            action: hasAnyTrips
                ? TextButton(
                    onPressed: openMyTrips,
                    style: TextButton.styleFrom(
                      foregroundColor: context.brandAccent,
                      textStyle: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    child: Semantics(
                      label: language.homeSeeAllMyTrips,
                      excludeSemantics: true,
                      child: Text(language.homeSeeAll),
                    ),
                  )
                : null,
          ),
        ),
        ...tripFeedSlivers(
          context: context,
          trips: tripsAsync.whenData(
            (trips) => openTripsOf(trips, userId: int.tryParse(user?.id ?? '')),
          ),
          onRetry: () => ref.invalidate(homeTripsProvider),
          emptyBuilder: () => hasAnyTrips
              ? EmptyState(
                  icon: Icons.luggage_outlined,
                  title: language.homeNoOpenTripsTitle,
                  subtitle: language.homeNoOpenTripsBody,
                  actionLabel: language.homeSeeAllMyTrips,
                  onAction: openMyTrips,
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
