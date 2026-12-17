import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/status_chip.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

const _defaultTripImageUrl =
    'https://miro.medium.com/v2/1*bZ-wbouQDCxKoLKRkGLcBQ.jpeg';

/// M3 Card-based trip display widget with image background.
class TripCard extends StatelessWidget {
  const TripCard({
    super.key,
    required this.trip,
    required this.onTap,
    this.showStatus = true,
    this.compact = false,
  });

  final TripDto trip;
  final VoidCallback onTap;
  final bool showStatus;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final dateFormat = DateFormat.MMMd();

    final title = (trip.title?.trim().isNotEmpty ?? false)
        ? trip.title!.trim()
        : trip.destination;

    final seatsInfo = trip.seatsLeft == 0
        ? 'Full'
        : '${trip.seatsLeft}/${trip.capacity} seats left';

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      shadowColor: colors.shadow.withValues(alpha: 0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image header section
            SizedBox(
              height: compact ? 100.h : 140.h,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Background image
                  Image.network(
                    _defaultTripImageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            colors.primary,
                            colors.primaryContainer,
                          ],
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
                          Colors.black.withValues(alpha: 0.5),
                        ],
                      ),
                    ),
                  ),
                  // Status chip at top right
                  if (showStatus)
                    Positioned(
                      top: AppSize.spaceMd,
                      right: AppSize.spaceMd,
                      child: StatusChip.fromString(trip.status, compact: true),
                    ),
                  // Title and destination at bottom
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
                          style: textStyles.titleMedium.copyWith(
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
                        if (trip.title != null &&
                            trip.title!.trim().isNotEmpty) ...[
                          SizedBox(height: 2.h),
                          Row(
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                size: 14.sp,
                                color: Colors.white.withValues(alpha: 0.9),
                              ),
                              SizedBox(width: 4.w),
                              Expanded(
                                child: Text(
                                  trip.destination,
                                  style: textStyles.bodySmall.copyWith(
                                    color: Colors.white.withValues(alpha: 0.9),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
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

            // Info section below image
            Padding(
              padding: EdgeInsets.all(AppSize.spaceMd),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Date and capacity row
                  Row(
                    children: [
                      // Dates
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 14.sp,
                        color: colors.textSecondary,
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        '${dateFormat.format(trip.startDate)} - ${dateFormat.format(trip.endDate)}',
                        style: textStyles.bodySmall.copyWith(
                          color: colors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      // Capacity
                      Icon(
                        Icons.people_outline,
                        size: 14.sp,
                        color: trip.seatsLeft == 0
                            ? colors.error
                            : colors.textSecondary,
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        seatsInfo,
                        style: textStyles.bodySmall.copyWith(
                          color: trip.seatsLeft == 0
                              ? colors.error
                              : colors.textSecondary,
                          fontWeight: trip.seatsLeft == 0
                              ? FontWeight.w600
                              : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  // Description if available and not compact
                  if (!compact &&
                      trip.description != null &&
                      trip.description!.trim().isNotEmpty) ...[
                    SizedBox(height: AppSize.spaceSm),
                    Text(
                      trip.description!.trim(),
                      style: textStyles.bodySmall.copyWith(
                        color: colors.textTertiary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
          ],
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
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: InkWell(
          onTap: onTap,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Background image
              Image.network(
                _defaultTripImageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        colors.primary,
                        colors.primaryContainer,
                      ],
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
