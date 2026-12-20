import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/empty_state.dart';
import 'package:ek_shathe_mobile/core/widgets/member_avatar.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/profiles/presentation/riverpod/profile_providers.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/bookmark_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/discover_filter_bar.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_feed.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_page_header.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class DiscoverPage extends ConsumerWidget {
  const DiscoverPage({super.key});

  /// First word of [name], or null when it is blank.
  static String? _firstWord(String? name) {
    final trimmed = name?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed.split(RegExp(r'\s+')).first;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = context.language;
    final filter = ref.watch(discoverFilterProvider);
    final filterNotifier = ref.read(discoverFilterProvider.notifier);
    final tripsAsync = ref.watch(discoverTripsProvider);
    // Name and photo come from the profile API; fall back to the session
    // user's name while it loads.
    final profile = ref.watch(myProfileProvider).value;
    final user = ref.watch(currentUserProvider).value;
    final fullName = profile?.name ?? user?.displayName ?? user?.username;
    final firstName = _firstWord(fullName);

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
            eyebrow: firstName == null
                ? language.discoverGreetingFallback
                : language.discoverGreeting(firstName),
            title: language.discoverHeadline,
            leading: _ProfileAvatarButton(
              name: fullName,
              imageUrl: profile?.avatarUrl,
            ),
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

/// The user's photo (or initials) in a white ring; opens the Profile tab.
class _ProfileAvatarButton extends StatelessWidget {
  const _ProfileAvatarButton({required this.name, required this.imageUrl});

  final String? name;
  final String? imageUrl;

  /// Logical size passed to MemberAvatar (it applies `.sp` itself).
  static const double _size = 50;

  @override
  Widget build(BuildContext context) {
    final accent = context.brandAccent;

    return Tooltip(
      message: context.language.profileMyTitle,
      child: GestureDetector(
        onTap: () => context.go(AppRoutePaths.myProfile),
        child: Container(
          padding: EdgeInsets.all(2.r),
          decoration: BoxDecoration(
            color: context.raisedSurface,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: context.color.shadow.withValues(
                  alpha: context.isDarkMode ? 0.25 : 0.08,
                ),
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: MemberAvatar(
            name: name,
            imageUrl: imageUrl,
            size: _size,
            backgroundColor: accent.withValues(
              alpha: context.isDarkMode ? 0.2 : 0.1,
            ),
            foregroundColor: accent,
          ),
        ),
      ),
    );
  }
}
