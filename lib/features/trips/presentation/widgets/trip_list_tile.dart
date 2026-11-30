import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_dto.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class TripListTile extends StatelessWidget {
  const TripListTile({
    required this.trip,
    required this.onTap,
    super.key,
  });

  final TripDto trip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat.yMMMd();
    final title = (trip.title?.trim().isNotEmpty ?? false)
        ? trip.title!.trim()
        : trip.destination;

    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(
        horizontal: AppSize.spaceMd,
        vertical: AppSize.spaceSm,
      ),
      title: Text(
        title,
        style: context.textStyle.bodyLarge.copyWith(
          color: context.color.textPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Padding(
        padding: EdgeInsets.only(top: AppSize.spaceXs),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              trip.destination,
              style: context.textStyle.bodyMedium.copyWith(
                color: context.color.textSecondary,
              ),
            ),
            Text(
              '${dateFormat.format(trip.startDate)} – ${dateFormat.format(trip.endDate)}',
              style: context.textStyle.bodySmall.copyWith(
                color: context.color.textSecondary,
              ),
            ),
            Text(
              '${trip.status} · ${trip.seatsLeft}/${trip.capacity} seats left',
              style: context.textStyle.bodySmall.copyWith(
                color: context.color.textSecondary,
              ),
            ),
          ],
        ),
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: context.color.icon,
      ),
    );
  }
}
