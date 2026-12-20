import 'package:ek_shathe_mobile/core/theme/app_colors.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/app_text_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Complete M3 theme configuration for the app.
class AppTheme {
  AppTheme._();

  static ThemeData light() => _build(AppColors.light);

  static ThemeData dark() => _build(AppColors.dark);

  static ThemeData _build(AppColors colors) {
    const textStyles = AppTextStyles();
    final brightness = colors.scaffold.computeLuminance() > 0.5
        ? Brightness.light
        : Brightness.dark;

    final colorScheme = ColorScheme(
      brightness: brightness,
      // Primary
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      primaryContainer: colors.primaryContainer,
      onPrimaryContainer: colors.onPrimaryContainer,
      // Secondary
      secondary: colors.secondary,
      onSecondary: colors.onSecondary,
      secondaryContainer: colors.secondaryContainer,
      onSecondaryContainer: colors.onSecondaryContainer,
      // Tertiary
      tertiary: colors.tertiary,
      onTertiary: colors.onTertiary,
      tertiaryContainer: colors.tertiaryContainer,
      onTertiaryContainer: colors.onTertiaryContainer,
      // Error
      error: colors.error,
      onError: colors.onError,
      errorContainer: colors.errorContainer,
      onErrorContainer: colors.onErrorContainer,
      // Surface
      surface: colors.surface,
      onSurface: colors.onSurface,
      surfaceContainerLowest: colors.surfaceContainerLowest,
      surfaceContainerLow: colors.surfaceContainerLow,
      surfaceContainer: colors.surfaceContainer,
      surfaceContainerHigh: colors.surfaceContainerHigh,
      surfaceContainerHighest: colors.surfaceContainerHighest,
      // Outline
      outline: colors.outline,
      outlineVariant: colors.outlineVariant,
      // Inverse
      inverseSurface: colors.inverseSurface,
      onInverseSurface: colors.onInverseSurface,
      inversePrimary: colors.inversePrimary,
      // Utility
      shadow: colors.shadow,
      scrim: colors.scrim,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.scaffold,

      // ─────────────────────────────────────────────────────────────────────
      // App Bar
      // ─────────────────────────────────────────────────────────────────────
      appBarTheme: AppBarTheme(
        backgroundColor: colors.scaffold,
        foregroundColor: colors.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textStyles.titleLarge.copyWith(
          color: colors.textPrimary,
        ),
        iconTheme: IconThemeData(color: colors.icon, size: 24.sp),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Card
      // ─────────────────────────────────────────────────────────────────────
      cardTheme: CardThemeData(
        color: colors.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.radius),
        ),
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Filled Button (Primary actions)
      // ─────────────────────────────────────────────────────────────────────
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          disabledBackgroundColor: colors.disabled.withValues(alpha: 0.12),
          disabledForegroundColor: colors.disabled.withValues(alpha: 0.38),
          minimumSize: Size.fromHeight(AppSize.buttonHeight),
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.radius),
          ),
          textStyle: textStyles.labelLarge,
        ),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Elevated Button (Legacy support, prefer FilledButton)
      // ─────────────────────────────────────────────────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          disabledBackgroundColor: colors.disabled.withValues(alpha: 0.12),
          disabledForegroundColor: colors.disabled.withValues(alpha: 0.38),
          minimumSize: Size.fromHeight(AppSize.buttonHeight),
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.radius),
          ),
          textStyle: textStyles.labelLarge,
          elevation: 1,
        ),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Outlined Button
      // ─────────────────────────────────────────────────────────────────────
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.primary,
          disabledForegroundColor: colors.disabled.withValues(alpha: 0.38),
          minimumSize: Size.fromHeight(AppSize.buttonHeight),
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.radius),
          ),
          side: BorderSide(color: colors.outline),
          textStyle: textStyles.labelLarge,
        ),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Text Button
      // ─────────────────────────────────────────────────────────────────────
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.primary,
          disabledForegroundColor: colors.disabled.withValues(alpha: 0.38),
          minimumSize: Size(48.w, 40.h),
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.radius),
          ),
          textStyle: textStyles.labelLarge,
        ),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Icon Button
      // ─────────────────────────────────────────────────────────────────────
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: colors.icon,
          disabledForegroundColor: colors.disabled.withValues(alpha: 0.38),
          minimumSize: Size(48.w, 48.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.radius),
          ),
        ),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Floating Action Button
      // ─────────────────────────────────────────────────────────────────────
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colors.primaryContainer,
        foregroundColor: colors.onPrimaryContainer,
        elevation: 3,
        highlightElevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.radius),
        ),
        extendedTextStyle: textStyles.labelLarge,
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Navigation Bar (Bottom Navigation)
      // ─────────────────────────────────────────────────────────────────────
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 80.h,
        indicatorColor: colors.secondaryContainer,
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.radius),
        ),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return textStyles.labelMedium.copyWith(
              color: colors.onSurface,
              fontWeight: FontWeight.w600,
            );
          }
          return textStyles.labelMedium.copyWith(
            color: colors.onSurface.withValues(alpha: 0.7),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(
              color: colors.onSecondaryContainer,
              size: 24.sp,
            );
          }
          return IconThemeData(
            color: colors.onSurface.withValues(alpha: 0.7),
            size: 24.sp,
          );
        }),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Dialog
      // ─────────────────────────────────────────────────────────────────────
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surfaceContainerHigh,
        surfaceTintColor: Colors.transparent,
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.radius),
        ),
        titleTextStyle: textStyles.headlineSmall.copyWith(
          color: colors.onSurface,
        ),
        contentTextStyle: textStyles.bodyMedium.copyWith(
          color: colors.onSurface.withValues(alpha: 0.7),
        ),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Bottom Sheet
      // ─────────────────────────────────────────────────────────────────────
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSize.radius),
          ),
        ),
        dragHandleColor: colors.outlineVariant,
        dragHandleSize: Size(32.w, 4.h),
        showDragHandle: true,
        modalBackgroundColor: colors.surfaceContainerLow,
        modalElevation: 1,
      ),

      // ─────────────────────────────────────────────────────────────────────
      // SnackBar
      // ─────────────────────────────────────────────────────────────────────
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.inverseSurface,
        contentTextStyle: textStyles.bodyMedium.copyWith(
          color: colors.onInverseSurface,
        ),
        actionTextColor: colors.inversePrimary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.radius),
        ),
        insetPadding: EdgeInsets.symmetric(
          horizontal: AppSize.spaceLg,
          vertical: AppSize.spaceMd,
        ),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Chip
      // ─────────────────────────────────────────────────────────────────────
      chipTheme: ChipThemeData(
        backgroundColor: colors.surfaceContainerLow,
        disabledColor: colors.disabled.withValues(alpha: 0.12),
        selectedColor: colors.secondaryContainer,
        secondarySelectedColor: colors.secondaryContainer,
        labelStyle: textStyles.labelMedium.copyWith(color: colors.onSurface),
        secondaryLabelStyle: textStyles.labelMedium.copyWith(
          color: colors.onSecondaryContainer,
        ),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.radius),
          side: BorderSide(color: colors.outlineVariant),
        ),
        side: BorderSide(color: colors.outlineVariant),
        showCheckmark: true,
        checkmarkColor: colors.onSecondaryContainer,
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Checkbox
      // ─────────────────────────────────────────────────────────────────────
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return colors.disabled.withValues(alpha: 0.38);
          }
          if (states.contains(WidgetState.selected)) {
            return colors.primary;
          }
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(colors.onPrimary),
        side: BorderSide(color: colors.outline, width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2.r)),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Switch
      // ─────────────────────────────────────────────────────────────────────
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return colors.disabled.withValues(alpha: 0.38);
          }
          if (states.contains(WidgetState.selected)) {
            return colors.onPrimary;
          }
          return colors.outline;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return colors.disabled.withValues(alpha: 0.12);
          }
          if (states.contains(WidgetState.selected)) {
            return colors.primary;
          }
          return colors.surfaceContainerHighest;
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.transparent;
          }
          return colors.outline;
        }),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Radio
      // ─────────────────────────────────────────────────────────────────────
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return colors.disabled.withValues(alpha: 0.38);
          }
          if (states.contains(WidgetState.selected)) {
            return colors.primary;
          }
          return colors.outline;
        }),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Date Picker
      // ─────────────────────────────────────────────────────────────────────
      datePickerTheme: DatePickerThemeData(
        backgroundColor: colors.surfaceContainerHigh,
        surfaceTintColor: Colors.transparent,
        headerBackgroundColor: colors.primary,
        headerForegroundColor: colors.onPrimary,
        headerHeadlineStyle: textStyles.headlineMedium,
        dayStyle: textStyles.bodyMedium,
        todayBackgroundColor: WidgetStateProperty.all(
          colors.primaryContainer.withValues(alpha: 0.3),
        ),
        todayForegroundColor: WidgetStateProperty.all(colors.primary),
        todayBorder: BorderSide.none,
        dayOverlayColor: WidgetStateProperty.all(
          colors.primary.withValues(alpha: 0.1),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.radius),
        ),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Progress Indicator
      // ─────────────────────────────────────────────────────────────────────
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colors.primary,
        linearTrackColor: colors.primaryContainer.withValues(alpha: 0.3),
        circularTrackColor: colors.primaryContainer.withValues(alpha: 0.3),
        refreshBackgroundColor: colors.surfaceContainerHigh,
      ),

      // ─────────────────────────────────────────────────────────────────────
      // List Tile
      // ─────────────────────────────────────────────────────────────────────
      listTileTheme: ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSize.spaceLg,
          vertical: AppSize.spaceSm,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.radius),
        ),
        titleTextStyle: textStyles.bodyLarge.copyWith(color: colors.onSurface),
        subtitleTextStyle: textStyles.bodyMedium.copyWith(
          color: colors.onSurface.withValues(alpha: 0.7),
        ),
        leadingAndTrailingTextStyle: textStyles.labelSmall.copyWith(
          color: colors.onSurface.withValues(alpha: 0.7),
        ),
        iconColor: colors.icon,
        tileColor: Colors.transparent,
        selectedTileColor: colors.primaryContainer.withValues(alpha: 0.1),
        selectedColor: colors.primary,
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Divider
      // ─────────────────────────────────────────────────────────────────────
      dividerTheme: DividerThemeData(
        color: colors.outlineVariant,
        thickness: 1,
        space: 1,
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Input Decoration
      // ─────────────────────────────────────────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surfaceContainerHighest,
        labelStyle: textStyles.bodyMedium.copyWith(color: colors.textSecondary),
        hintStyle: textStyles.bodyMedium.copyWith(color: colors.textTertiary),
        errorStyle: textStyles.bodySmall.copyWith(color: colors.error),
        helperStyle: textStyles.bodySmall.copyWith(color: colors.textSecondary),
        // Compact, consistent field height across the app (a bit shorter
        // than the 48 buttons): dense layout, tighter vertical padding and
        // icon slots that don't stretch the field.
        isDense: true,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSize.spaceLg,
          vertical: AppSize.fieldPaddingV,
        ),
        prefixIconConstraints: BoxConstraints(
          minWidth: AppSize.fieldIconSlot,
          minHeight: AppSize.fieldIconSlot,
        ),
        suffixIconConstraints: BoxConstraints(
          minWidth: AppSize.fieldIconSlot,
          minHeight: AppSize.fieldIconSlot,
        ),
        // Light grey outline while not focused; focus/error styles below.
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSize.radius),
          borderSide: BorderSide(color: colors.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSize.radius),
          borderSide: BorderSide(color: colors.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSize.radius),
          borderSide: BorderSide(color: colors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSize.radius),
          borderSide: BorderSide(color: colors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSize.radius),
          borderSide: BorderSide(color: colors.error, width: 2),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSize.radius),
          borderSide: BorderSide(
            color: colors.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Tab Bar
      // ─────────────────────────────────────────────────────────────────────
      tabBarTheme: TabBarThemeData(
        indicatorColor: colors.primary,
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: colors.primary,
        unselectedLabelColor: colors.onSurface.withValues(alpha: 0.7),
        labelStyle: textStyles.titleSmall,
        unselectedLabelStyle: textStyles.titleSmall,
        dividerColor: colors.outlineVariant,
        overlayColor: WidgetStateProperty.all(
          colors.primary.withValues(alpha: 0.1),
        ),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Badge
      // ─────────────────────────────────────────────────────────────────────
      badgeTheme: BadgeThemeData(
        backgroundColor: colors.error,
        textColor: colors.onError,
        textStyle: textStyles.labelSmall.copyWith(
          color: colors.onError,
          fontWeight: FontWeight.w600,
        ),
        smallSize: 6.sp,
        largeSize: 16.sp,
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Icon Theme
      // ─────────────────────────────────────────────────────────────────────
      iconTheme: IconThemeData(color: colors.icon, size: 24.sp),
      primaryIconTheme: IconThemeData(color: colors.onPrimary, size: 24.sp),

      // ─────────────────────────────────────────────────────────────────────
      // Divider Color
      // ─────────────────────────────────────────────────────────────────────
      dividerColor: colors.outlineVariant,

      // ─────────────────────────────────────────────────────────────────────
      // Text Theme
      // ─────────────────────────────────────────────────────────────────────
      textTheme: TextTheme(
        displayLarge: textStyles.displayLarge.copyWith(color: colors.onSurface),
        displayMedium: textStyles.displayMedium.copyWith(
          color: colors.onSurface,
        ),
        displaySmall: textStyles.displaySmall.copyWith(color: colors.onSurface),
        headlineLarge: textStyles.headlineLarge.copyWith(
          color: colors.onSurface,
        ),
        headlineMedium: textStyles.headlineMedium.copyWith(
          color: colors.onSurface,
        ),
        headlineSmall: textStyles.headlineSmall.copyWith(
          color: colors.onSurface,
        ),
        titleLarge: textStyles.titleLarge.copyWith(color: colors.onSurface),
        titleMedium: textStyles.titleMedium.copyWith(color: colors.onSurface),
        titleSmall: textStyles.titleSmall.copyWith(color: colors.onSurface),
        bodyLarge: textStyles.bodyLarge.copyWith(color: colors.onSurface),
        bodyMedium: textStyles.bodyMedium.copyWith(color: colors.onSurface),
        bodySmall: textStyles.bodySmall.copyWith(
          color: colors.onSurface.withValues(alpha: 0.7),
        ),
        labelLarge: textStyles.labelLarge.copyWith(color: colors.onSurface),
        labelMedium: textStyles.labelMedium.copyWith(color: colors.onSurface),
        labelSmall: textStyles.labelSmall.copyWith(
          color: colors.onSurface.withValues(alpha: 0.7),
        ),
      ),

      // ─────────────────────────────────────────────────────────────────────
      // Extensions
      // ─────────────────────────────────────────────────────────────────────
      extensions: <ThemeExtension<dynamic>>[colors, textStyles],
    );
  }
}
