import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:material_ui/material_ui.dart';

/// [showDatePicker] with a picker-safe theme. See [_pickerTheme].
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
    builder: _pickerTheme,
  );
}

/// [showDateRangePicker] with a picker-safe theme. See [_pickerTheme].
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
    builder: _pickerTheme,
  );
}

/// The app's text styles are scaled with ScreenUtil (`.sp`), but the Material
/// pickers lay out their headers and toolbars at fixed heights. On larger
/// screens the scaled text overflows them ("BOTTOM OVERFLOWED", a clipped
/// Save button). Inside the pickers, use Material's standard unscaled
/// typography, keep the app's colors and font, and cap system text scaling.
Widget _pickerTheme(BuildContext context, Widget? child) {
  final base = Theme.of(context);
  final colors = context.color;
  final plain = ThemeData(
    useMaterial3: true,
    brightness: base.brightness,
    colorScheme: base.colorScheme,
  );
  final textTheme = plain.textTheme.apply(
    fontFamily: base.textTheme.bodyMedium?.fontFamily,
    bodyColor: colors.textPrimary,
    displayColor: colors.textPrimary,
  );

  return MediaQuery.withClampedTextScaling(
    maxScaleFactor: 1.2,
    child: Theme(
      data: base.copyWith(
        textTheme: textTheme,
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: colors.primary,
            textStyle: textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        iconButtonTheme: const IconButtonThemeData(),
        datePickerTheme: DatePickerThemeData(
          backgroundColor: colors.surface,
          surfaceTintColor: Colors.transparent,
          headerBackgroundColor: colors.primary,
          headerForegroundColor: colors.onPrimary,
          // Explicit, unscaled sizes with headroom for the fixed-height
          // headers (the defaults leave almost none).
          headerHeadlineStyle: textTheme.headlineSmall?.copyWith(height: 1.2),
          headerHelpStyle: textTheme.labelLarge,
          rangePickerHeaderHeadlineStyle: textTheme.titleLarge?.copyWith(
            height: 1.2,
          ),
          rangePickerHeaderHelpStyle: textTheme.titleSmall,
          dayStyle: textTheme.bodyLarge,
          weekdayStyle: textTheme.bodyLarge,
          yearStyle: textTheme.bodyLarge,
          rangePickerBackgroundColor: colors.surface,
          rangePickerSurfaceTintColor: Colors.transparent,
          // The full-screen range picker keeps a light header so its Save
          // button (primary text) stays readable.
          rangePickerHeaderBackgroundColor: colors.surface,
          rangePickerHeaderForegroundColor: colors.textPrimary,
          rangeSelectionBackgroundColor: colors.primary.withValues(alpha: 0.12),
          todayForegroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? colors.onPrimary
                : colors.primary,
          ),
          todayBorder: BorderSide(color: colors.primary),
          dividerColor: colors.outlineVariant,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.radius),
          ),
        ),
      ),
      child: child!,
    ),
  );
}
