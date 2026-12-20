import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:material_ui/material_ui.dart';

/// [showDatePicker] with the standard Material 3 look (light header, no
/// custom colors), made picker-safe. See [_safeTypography].
Future<DateTime?> showAppDatePicker({
  required BuildContext context,
  required DateTime initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
  String? helpText,
}) {
  return showDatePicker(
    context: context,
    initialDate: initialDate,
    firstDate: firstDate,
    lastDate: lastDate,
    helpText: helpText,
    builder: _defaultPickerTheme,
  );
}

/// [showDateRangePicker] with a light header band. See [_rangePickerTheme].
Future<DateTimeRange?> showAppDateRangePicker({
  required BuildContext context,
  required DateTime firstDate,
  required DateTime lastDate,
  DateTimeRange? initialDateRange,
  String? helpText,
}) {
  return showDateRangePicker(
    context: context,
    firstDate: firstDate,
    lastDate: lastDate,
    initialDateRange: initialDateRange,
    helpText: helpText,
    builder: _rangePickerTheme,
  );
}

/// The app's text styles are scaled with ScreenUtil (`.sp`), but the Material
/// pickers lay out their headers and toolbars at fixed heights. On larger
/// screens the scaled text overflows them ("BOTTOM OVERFLOWED", a clipped
/// Save button). Inside the pickers, use Material's standard unscaled
/// typography (with the app's font) instead.
TextTheme _safeTypography(BuildContext context) {
  final base = Theme.of(context);
  final colors = context.color;
  final plain = ThemeData(
    useMaterial3: true,
    brightness: base.brightness,
    colorScheme: base.colorScheme,
  );
  return plain.textTheme.apply(
    fontFamily: base.textTheme.bodyMedium?.fontFamily,
    bodyColor: colors.textPrimary,
    displayColor: colors.textPrimary,
  );
}

/// Material's default date picker: only the app's color scheme and font,
/// with picker-safe typography and capped system text scaling.
Widget _defaultPickerTheme(BuildContext context, Widget? child) {
  final base = Theme.of(context);
  return MediaQuery.withClampedTextScaling(
    maxScaleFactor: 1.2,
    child: Theme(
      data: base.copyWith(
        textTheme: _safeTypography(context),
        // Drop the app's picker, button and icon button styling so Material's
        // defaults apply.
        datePickerTheme: const DatePickerThemeData(),
        textButtonTheme: const TextButtonThemeData(),
        iconButtonTheme: const IconButtonThemeData(),
      ),
      child: child!,
    ),
  );
}

/// Full-screen date range picker: Material's layout with a light grey
/// header band (close, Save, title and the picked range) so it reads apart
/// from the calendar, navy text, and picker-safe typography.
Widget _rangePickerTheme(BuildContext context, Widget? child) {
  final base = Theme.of(context);
  final colors = context.color;
  final textTheme = _safeTypography(context);
  final accent = context.brandAccent;

  return MediaQuery.withClampedTextScaling(
    maxScaleFactor: 1.2,
    child: Theme(
      data: base.copyWith(
        textTheme: textTheme,
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: accent,
            textStyle: textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        iconButtonTheme: const IconButtonThemeData(),
        datePickerTheme: DatePickerThemeData(
          rangePickerBackgroundColor: colors.surface,
          rangePickerSurfaceTintColor: Colors.transparent,
          rangePickerHeaderBackgroundColor: context.pageBackground,
          rangePickerHeaderForegroundColor: accent,
          rangePickerHeaderHelpStyle: textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w500,
          ),
          // Unscaled, with headroom for the fixed-height header.
          rangePickerHeaderHeadlineStyle: textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            height: 1.2,
          ),
          dayStyle: textTheme.bodyLarge,
          weekdayStyle: textTheme.bodyLarge,
          rangeSelectionBackgroundColor: accent.withValues(alpha: 0.12),
          todayForegroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? context.onBrandAccent
                : accent,
          ),
          todayBorder: BorderSide(color: accent),
          dividerColor: colors.outlineVariant,
        ),
      ),
      child: child!,
    ),
  );
}
