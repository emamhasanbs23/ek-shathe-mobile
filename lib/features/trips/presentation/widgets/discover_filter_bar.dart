import 'dart:async';

import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/app_date_pickers.dart';
import 'package:ek_shathe_mobile/features/trips/domain/entities/trip_filter.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_page_header.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_search_field.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

typedef DateRange = ({DateTime start, DateTime end});

/// Quick date presets shown as chips under the search field.
enum DatePreset {
  thisWeekend,
  nextWeek,
  thisMonth,
  nextMonth;

  /// The preset's inclusive range, computed from [today] (date only).
  DateRange rangeFrom(DateTime today) {
    DateTime day(int offset) =>
        DateTime(today.year, today.month, today.day + offset);
    switch (this) {
      case DatePreset.thisWeekend:
        // On Sunday only today is left of the weekend.
        if (today.weekday == DateTime.sunday) return (start: today, end: today);
        final toSaturday = DateTime.saturday - today.weekday;
        return (start: day(toSaturday), end: day(toSaturday + 1));
      case DatePreset.nextWeek:
        final toMonday = 8 - today.weekday;
        return (start: day(toMonday), end: day(toMonday + 6));
      case DatePreset.thisMonth:
        return (start: today, end: DateTime(today.year, today.month + 1, 0));
      case DatePreset.nextMonth:
        // DateTime normalises month 13 to January of the next year.
        return (
          start: DateTime(today.year, today.month + 1),
          end: DateTime(today.year, today.month + 2, 0),
        );
    }
  }
}

/// Search field + calendar button, then a row of date chips.
class DiscoverFilterBar extends StatelessWidget {
  const DiscoverFilterBar({
    super.key,
    required this.filter,
    required this.onQueryChanged,
    required this.onRangeChanged,
  });

  final TripFilter filter;
  final ValueChanged<String> onQueryChanged;
  final ValueChanged<DateRange?> onRangeChanged;

  static DateTime _today() => DateUtils.dateOnly(DateTime.now());

  Future<void> _pickRange(BuildContext context) async {
    final today = _today();
    final current = filter.range;
    final picked = await showAppDateRangePicker(
      context: context,
      firstDate: today,
      lastDate: DateTime(today.year + 5),
      helpText: context.language.tripsDateRangeHelp,
      initialDateRange: current == null
          ? null
          : DateTimeRange(
              // Keep a previously chosen range valid for the picker bounds.
              start: current.start.isBefore(today) ? today : current.start,
              end: current.end.isBefore(today) ? today : current.end,
            ),
    );
    if (picked != null) {
      onRangeChanged((start: picked.start, end: picked.end));
    }
  }

  String _rangeLabel(BuildContext context, DateRange r) {
    final locale = Localizations.localeOf(context).toString();
    final startFormat = DateFormat.MMMd(locale);
    if (r.start == r.end) return startFormat.format(r.end);
    final endFormat = r.start.month == r.end.month && r.start.year == r.end.year
        ? DateFormat.d(locale)
        : DateFormat.MMMd(locale);
    return '${startFormat.format(r.start)} – ${endFormat.format(r.end)}';
  }

  @override
  Widget build(BuildContext context) {
    final language = context.language;
    final today = _today();
    final range = filter.range;
    final activePreset = range == null
        ? null
        : DatePreset.values
              .where((p) => p.rangeFrom(today) == range)
              .firstOrNull;
    final isCustomRange = range != null && activePreset == null;

    String presetLabel(DatePreset preset) => switch (preset) {
      DatePreset.thisWeekend => language.discoverDatesThisWeekend,
      DatePreset.nextWeek => language.discoverDatesNextWeek,
      DatePreset.thisMonth => language.discoverDatesThisMonth,
      DatePreset.nextMonth => language.discoverDatesNextMonth,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: tripPageGutter),
          child: Row(
            children: [
              Expanded(
                child: TripSearchField(
                  hintText: language.tripsSearchHint,
                  initialValue: filter.query,
                  onChanged: onQueryChanged,
                ),
              ),
              SizedBox(width: AppSize.spaceSm),
              SquareIconButton(
                icon: Icons.calendar_today_rounded,
                tooltip: language.discoverPickDates,
                size: AppSize.buttonHeight,
                // Same look as the search field beside it.
                iconColor: context.color.icon,
                borderColor: context.color.outlineVariant,
                onPressed: () => unawaited(_pickRange(context)),
              ),
            ],
          ),
        ),
        SizedBox(height: AppSize.spaceMd),
        SizedBox(
          height: 34.h,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: tripPageGutter),
            children: [
              if (isCustomRange) ...[
                _DateChip(
                  label: _rangeLabel(context, range),
                  icon: Icons.close_rounded,
                  selected: true,
                  tooltip: language.tripsDateRangeClear,
                  onTap: () => onRangeChanged(null),
                ),
                SizedBox(width: AppSize.spaceSm),
              ],
              _DateChip(
                label: language.tripsDateRangeAny,
                selected: range == null,
                onTap: () => onRangeChanged(null),
              ),
              for (final preset in DatePreset.values) ...[
                SizedBox(width: AppSize.spaceSm),
                _DateChip(
                  label: presetLabel(preset),
                  selected: preset == activePreset,
                  onTap: () => onRangeChanged(
                    preset == activePreset ? null : preset.rangeFrom(today),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _DateChip extends StatelessWidget {
  const _DateChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
    this.tooltip,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  /// Trailing icon (e.g. clear on the custom-range chip).
  final IconData? icon;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final foreground = selected ? context.onBrandAccent : colors.textPrimary;
    final radius = BorderRadius.circular(99);

    final chip = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      decoration: BoxDecoration(
        color: selected ? context.brandAccent : context.raisedSurface,
        borderRadius: radius,
        border: Border.all(
          color: selected
              ? Colors.transparent
              : colors.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            unawaited(HapticFeedback.selectionClick());
            onTap();
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSize.spaceMd),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: context.textStyle.labelLarge.copyWith(
                    color: foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (icon != null) ...[
                  SizedBox(width: AppSize.spaceXs),
                  Icon(icon, size: 14.sp, color: foreground),
                ],
              ],
            ),
          ),
        ),
      ),
    );

    return tooltip == null ? chip : Tooltip(message: tooltip, child: chip);
  }
}
