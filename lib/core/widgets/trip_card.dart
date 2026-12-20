import 'dart:async';

import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/status_chip.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

const _evenTripImageUrl =
    'https://media.istockphoto.com/id/1093110112/photo/picturesque-morning-in-plitvice-national-park-colorful-spring-scene-of-green-forest-with-pure.jpg?s=612x612&w=0&k=20&c=lpQ1sQI49bYbTp9WQ_EfVltAqSP1DXg0Ia7APTjjxz4=';
const oddTripImageUrl =
    'https://static.vecteezy.com/system/resources/thumbnails/060/286/820/small/four-people-with-backpacks-standing-on-a-hill-at-sunset-free-photo.jpeg';

/// Cover photo for a trip card. In a list pass the card's [position], so
/// the two photos alternate card by card (ids alone can repeat parity, e.g.
/// 12 then 14, giving two identical covers in a row). Without a position it
/// falls back to the trip id.
String tripImageUrl(TripDto trip, {int? position}) =>
    (position ?? trip.id).isEven ? _evenTripImageUrl : oddTripImageUrl;

/// Soft pastel covers, picked per trip; shown behind the cover photo while
/// it loads or if it fails.
const _coverTints = <Color>[
  Color(0xFFCFDACB), // sage
  Color(0xFFC6D6D2), // sea glass
  Color(0xFFD6D3E6), // lavender
  Color(0xFFE6D9C8), // sand
  Color(0xFFCAD9E6), // sky
];

/// The pastel cover colour for [trip], muted in dark mode.
Color tripCoverColor(BuildContext context, TripDto trip) {
  final tint = _coverTints[trip.id.abs() % _coverTints.length];
  return context.isDarkMode
      ? Color.lerp(tint, context.color.surfaceContainerHighest, 0.78)!
      : tint;
}

/// Trip card: pastel cover with status and bookmark, then title, place,
/// dates, length and, for open trips, a seats-filled bar.
class TripCard extends StatelessWidget {
  const TripCard({
    super.key,
    required this.trip,
    required this.onTap,
    this.isBookmarked = false,
    this.onBookmarkPressed,
    this.position,
  });

  final TripDto trip;
  final VoidCallback onTap;
  final bool isBookmarked;

  /// Index in the list; picks the alternating cover photo.
  final int? position;

  /// Shows the bookmark button when non-null.
  final VoidCallback? onBookmarkPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;
    final radius = BorderRadius.circular(16);

    final title = (trip.title?.trim().isNotEmpty ?? false)
        ? trip.title!.trim()
        : trip.destination;
    final start = DateUtils.dateOnly(trip.startDate);
    final end = DateUtils.dateOnly(trip.endDate);
    final days = end.difference(start).inDays + 1;
    final isOpen = trip.status == 'OPEN';
    final isFull = trip.seatsLeft <= 0;
    final filled = trip.capacity <= 0
        ? 0.0
        : ((trip.capacity - trip.seatsLeft) / trip.capacity).clamp(0.0, 1.0);

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: colors.shadow.withValues(
              alpha: context.isDarkMode ? 0.3 : 0.05,
            ),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: context.raisedSurface,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: colors.outlineVariant.withValues(alpha: 0.4)),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(AppSize.spaceSm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Cover(
                  trip: trip,
                  position: position,
                  isBookmarked: isBookmarked,
                  onBookmarkPressed: onBookmarkPressed,
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppSize.spaceXs,
                    AppSize.spaceMd,
                    AppSize.spaceXs,
                    AppSize.spaceXs,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textStyles.titleMedium.copyWith(
                                fontWeight: FontWeight.w700,
                                color: context.isDarkMode
                                    ? colors.textPrimary
                                    : colors.primary,
                              ),
                            ),
                          ),
                          SizedBox(width: AppSize.spaceSm),
                          _Pill(
                            label: language.tripCardDays(days),
                            background: context.isDarkMode
                                ? colors.primaryContainer
                                : colors.primary.withValues(alpha: 0.08),
                            foreground: context.brandAccent,
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 14.sp,
                            color: colors.textSecondary,
                          ),
                          SizedBox(width: 4.w),
                          Expanded(
                            child: Text(
                              '${trip.destination} · '
                              '${_dateRangeLabel(context, start, end)}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textStyles.bodySmall.copyWith(
                                color: colors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      // Seats only matter while people can still ask to join.
                      if (isOpen) ...[
                        SizedBox(height: AppSize.spaceMd),
                        Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(99),
                                child: LinearProgressIndicator(
                                  value: filled,
                                  minHeight: 4.h,
                                  color: isFull
                                      ? colors.error
                                      : context.brandAccent,
                                  backgroundColor: context.isDarkMode
                                      ? colors.surfaceContainerHighest
                                      : colors.primary.withValues(alpha: 0.08),
                                ),
                              ),
                            ),
                            SizedBox(width: AppSize.spaceMd),
                            Text(
                              isFull
                                  ? language.tripCardFull
                                  : language.tripCardSeatsLeft(
                                      trip.seatsLeft,
                                      trip.capacity,
                                    ),
                              style: textStyles.labelMedium.copyWith(
                                fontWeight: FontWeight.w600,
                                color: isFull
                                    ? colors.error
                                    : colors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// "Dec 24 – 26", or "Dec 30 – Jan 2" across months.
  static String _dateRangeLabel(
    BuildContext context,
    DateTime start,
    DateTime end,
  ) {
    final locale = Localizations.localeOf(context).toString();
    final first = DateFormat.MMMd(locale).format(start);
    if (start == end) return first;
    final sameMonth = start.year == end.year && start.month == end.month;
    final last = sameMonth
        ? DateFormat.d(locale).format(end)
        : DateFormat.MMMd(locale).format(end);
    return '$first – $last';
  }
}

class _Cover extends StatelessWidget {
  const _Cover({
    required this.trip,
    required this.position,
    required this.isBookmarked,
    required this.onBookmarkPressed,
  });

  final TripDto trip;
  final int? position;
  final bool isBookmarked;
  final VoidCallback? onBookmarkPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final background = tripCoverColor(context, trip);
    final ink = context.isDarkMode
        ? colors.textSecondary
        : Colors.black.withValues(alpha: 0.5);

    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        height: 140.h,
        width: double.infinity,
        child: ColoredBox(
          color: background,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                tripImageUrl(trip, position: position),
                fit: BoxFit.cover,
                frameBuilder: (context, child, frame, wasSyncLoaded) =>
                    wasSyncLoaded || frame != null
                    ? Stack(
                        fit: StackFit.expand,
                        children: [child, const _PhotoScrim()],
                      )
                    : _CoverPlaceholder(trip: trip, ink: ink),
                errorBuilder: (context, error, stackTrace) =>
                    _CoverPlaceholder(trip: trip, ink: ink),
              ),
              // Darkens the top edge so the status pill and bookmark read.
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.center,
                    colors: [
                      Colors.black.withValues(alpha: 0.25),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              Positioned(
                top: AppSize.spaceSm,
                left: AppSize.spaceSm,
                child: _StatusPill(status: trip.status),
              ),
              if (trip.joinRequestStatus == 'PENDING')
                Positioned(
                  bottom: AppSize.spaceSm,
                  left: AppSize.spaceSm,
                  child: const _JoinRequestSentPill(),
                ),
              if (onBookmarkPressed != null)
                Positioned(
                  top: AppSize.spaceSm,
                  right: AppSize.spaceSm,
                  child: _BookmarkButton(
                    isBookmarked: isBookmarked,
                    onPressed: onBookmarkPressed!,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Soft black wash over a loaded cover photo: deeper at the top and bottom
/// edges, nearly clear in the middle, for a richer, moodier image.
class _PhotoScrim extends StatelessWidget {
  const _PhotoScrim();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withValues(alpha: 0.18),
            Colors.black.withValues(alpha: 0.06),
            Colors.black.withValues(alpha: 0.38),
          ],
          stops: const [0, 0.45, 1],
        ),
      ),
    );
  }
}

/// Icon and destination on the pastel cover, while the photo loads or if it
/// fails.
class _CoverPlaceholder extends StatelessWidget {
  const _CoverPlaceholder({required this.trip, required this.ink});

  final TripDto trip;
  final Color ink;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.landscape_rounded,
            size: 28.sp,
            color: ink.withValues(alpha: 0.35),
          ),
          SizedBox(height: 4.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Text(
              trip.destination,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textStyle.bodyMedium.copyWith(
                color: ink,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final language = context.language;
    final tripStatus = TripStatus.values.firstWhere(
      (s) => s.name.toUpperCase() == status.toUpperCase(),
      orElse: () => TripStatus.open,
    );
    final (label, dot) = switch (tripStatus) {
      TripStatus.open => (language.tripStatusOpen, colors.success),
      TripStatus.started => (language.tripStatusStarted, colors.info),
      TripStatus.settling => (language.tripStatusSettling, colors.warning),
      TripStatus.completed => (
        language.tripStatusCompleted,
        colors.textTertiary,
      ),
      TripStatus.cancelled => (language.tripStatusCancelled, colors.error),
    };

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: context.raisedSurface,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6.r,
            height: 6.r,
            decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
          ),
          SizedBox(width: 6.w),
          Text(
            label,
            style: context.textStyle.labelMedium.copyWith(
              color: dot,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

/// "Join request sent" marker shown on Discover cards awaiting approval.
class _JoinRequestSentPill extends StatelessWidget {
  const _JoinRequestSentPill();

  @override
  Widget build(BuildContext context) {
    final colors = context.color;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: context.raisedSurface,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.schedule_rounded, size: 14.sp, color: colors.warning),
          SizedBox(width: 6.w),
          Text(
            context.language.tripCardJoinRequestSent,
            style: context.textStyle.labelMedium.copyWith(
              color: colors.warning,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _BookmarkButton extends StatelessWidget {
  const _BookmarkButton({required this.isBookmarked, required this.onPressed});

  final bool isBookmarked;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final language = context.language;

    return Tooltip(
      message: isBookmarked ? language.bookmarkRemove : language.bookmarkAdd,
      child: Material(
        color: context.raisedSurface,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            unawaited(HapticFeedback.selectionClick());
            onPressed();
          },
          child: SizedBox.square(
            dimension: 34.r,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: Icon(
                isBookmarked
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                key: ValueKey(isBookmarked),
                size: 18.sp,
                color: context.brandAccent,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppSize.radius),
      ),
      child: Text(
        label,
        style: context.textStyle.labelMedium.copyWith(
          color: foreground,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// Compact trip card for horizontal scrolling lists with image background.
class TripCardCompact extends StatelessWidget {
  const TripCardCompact({
    super.key,
    required this.trip,
    required this.onTap,
    this.width,
  });

  final TripDto trip;
  final VoidCallback onTap;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final dateFormat = DateFormat.MMMd();

    final title = (trip.title?.trim().isNotEmpty ?? false)
        ? trip.title!.trim()
        : trip.destination;

    return SizedBox(
      width: width ?? 200.w,
      child: Card(
        clipBehavior: Clip.antiAlias,
        elevation: 2,
        shadowColor: colors.shadow.withValues(alpha: 0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.radius),
        ),
        child: InkWell(
          onTap: onTap,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Background image
              Image.network(
                tripImageUrl(trip),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [colors.primary, colors.primaryContainer],
                    ),
                  ),
                ),
              ),
              // Gradient overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.1),
                      Colors.black.withValues(alpha: 0.6),
                    ],
                  ),
                ),
              ),
              // Status chip at top right
              Positioned(
                top: AppSize.spaceSm,
                right: AppSize.spaceSm,
                child: StatusChip.fromString(trip.status, compact: true),
              ),
              // Content at bottom
              Positioned(
                left: AppSize.spaceMd,
                right: AppSize.spaceMd,
                bottom: AppSize.spaceMd,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: textStyles.titleSmall.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        shadows: [
                          Shadow(
                            color: Colors.black.withValues(alpha: 0.5),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 12.sp,
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            trip.destination,
                            style: textStyles.labelSmall.copyWith(
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 10.sp,
                          color: Colors.white.withValues(alpha: 0.7),
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          '${dateFormat.format(trip.startDate)} - ${dateFormat.format(trip.endDate)}',
                          style: textStyles.labelSmall.copyWith(
                            color: Colors.white.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
