import 'package:ek_shathe_mobile/core/theme/app_palette.dart';
import 'package:material_ui/material_ui.dart';

/// M3 app colors for light and dark mode. Access via `context.color`.
/// Expanded to 35+ properties for comprehensive Material 3 theming.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    // Primary
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    // Secondary
    required this.secondary,
    required this.onSecondary,
    required this.secondaryContainer,
    required this.onSecondaryContainer,
    // Tertiary
    required this.tertiary,
    required this.onTertiary,
    required this.tertiaryContainer,
    required this.onTertiaryContainer,
    // Surface
    required this.surface,
    required this.onSurface,
    required this.surfaceDim,
    required this.surfaceBright,
    required this.surfaceContainerLowest,
    required this.surfaceContainerLow,
    required this.surfaceContainer,
    required this.surfaceContainerHigh,
    required this.surfaceContainerHighest,
    // Outline
    required this.outline,
    required this.outlineVariant,
    // Inverse
    required this.inverseSurface,
    required this.onInverseSurface,
    required this.inversePrimary,
    // Semantic
    required this.error,
    required this.onError,
    required this.errorContainer,
    required this.onErrorContainer,
    required this.success,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.warning,
    required this.warningContainer,
    required this.onWarningContainer,
    required this.info,
    required this.infoContainer,
    required this.onInfoContainer,
    // Utility
    required this.shadow,
    required this.scrim,
    // Legacy compatibility
    required this.scaffold,
    required this.border,
    required this.icon,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.disabled,
  });

  static const light = AppColors(
    // Primary
    primary: AppPalette.brand,
    onPrimary: AppPalette.white,
    primaryContainer: AppPalette.primaryContainerLight,
    onPrimaryContainer: AppPalette.onPrimaryContainerLight,
    // Secondary
    secondary: AppPalette.accent,
    onSecondary: AppPalette.white,
    secondaryContainer: AppPalette.secondaryContainerLight,
    onSecondaryContainer: AppPalette.onSecondaryContainerLight,
    // Tertiary
    tertiary: AppPalette.tertiary,
    onTertiary: AppPalette.white,
    tertiaryContainer: AppPalette.tertiaryContainerLight,
    onTertiaryContainer: AppPalette.onTertiaryContainerLight,
    // Surface
    surface: AppPalette.surfaceContainerLowestLight,
    onSurface: AppPalette.neutral80,
    surfaceDim: AppPalette.surfaceDimLight,
    surfaceBright: AppPalette.surfaceBrightLight,
    surfaceContainerLowest: AppPalette.surfaceContainerLowestLight,
    surfaceContainerLow: AppPalette.surfaceContainerLowLight,
    surfaceContainer: AppPalette.surfaceContainerLight,
    surfaceContainerHigh: AppPalette.surfaceContainerHighLight,
    surfaceContainerHighest: AppPalette.surfaceContainerHighestLight,
    // Outline
    outline: AppPalette.outlineLight,
    outlineVariant: AppPalette.outlineVariantLight,
    // Inverse
    inverseSurface: AppPalette.inverseSurfaceLight,
    onInverseSurface: AppPalette.onInverseSurfaceLight,
    inversePrimary: AppPalette.inversePrimaryLight,
    // Semantic
    error: AppPalette.error,
    onError: AppPalette.white,
    errorContainer: AppPalette.errorContainer,
    onErrorContainer: AppPalette.onErrorContainer,
    success: AppPalette.success,
    successContainer: AppPalette.successContainer,
    onSuccessContainer: AppPalette.onSuccessContainer,
    warning: AppPalette.warning,
    warningContainer: AppPalette.warningContainer,
    onWarningContainer: AppPalette.onWarningContainer,
    info: AppPalette.info,
    infoContainer: AppPalette.infoContainer,
    onInfoContainer: AppPalette.onInfoContainer,
    // Utility
    shadow: AppPalette.shadow,
    scrim: AppPalette.scrim,
    // Legacy compatibility
    scaffold: AppPalette.white,
    border: AppPalette.neutral20,
    icon: AppPalette.neutral60,
    textPrimary: AppPalette.neutral80,
    textSecondary: AppPalette.neutral60,
    textTertiary: AppPalette.neutral40,
    disabled: AppPalette.neutral40,
  );

  static const dark = AppColors(
    // Primary
    primary: AppPalette.brandDark,
    onPrimary: AppPalette.white,
    primaryContainer: AppPalette.primaryContainerDark,
    onPrimaryContainer: AppPalette.onPrimaryContainerDark,
    // Secondary
    secondary: AppPalette.accent,
    onSecondary: AppPalette.white,
    secondaryContainer: AppPalette.secondaryContainerDark,
    onSecondaryContainer: AppPalette.onSecondaryContainerDark,
    // Tertiary
    tertiary: AppPalette.tertiary,
    onTertiary: AppPalette.white,
    tertiaryContainer: AppPalette.tertiaryContainerDark,
    onTertiaryContainer: AppPalette.onTertiaryContainerDark,
    // Surface
    surface: AppPalette.surfaceContainerLowestDark,
    onSurface: AppPalette.white,
    surfaceDim: AppPalette.surfaceDimDark,
    surfaceBright: AppPalette.surfaceBrightDark,
    surfaceContainerLowest: AppPalette.surfaceContainerLowestDark,
    surfaceContainerLow: AppPalette.surfaceContainerLowDark,
    surfaceContainer: AppPalette.surfaceContainerDark,
    surfaceContainerHigh: AppPalette.surfaceContainerHighDark,
    surfaceContainerHighest: AppPalette.surfaceContainerHighestDark,
    // Outline
    outline: AppPalette.outlineDark,
    outlineVariant: AppPalette.outlineVariantDark,
    // Inverse
    inverseSurface: AppPalette.inverseSurfaceDark,
    onInverseSurface: AppPalette.onInverseSurfaceDark,
    inversePrimary: AppPalette.inversePrimaryDark,
    // Semantic
    error: AppPalette.error,
    onError: AppPalette.white,
    errorContainer: AppPalette.errorContainer,
    onErrorContainer: AppPalette.onErrorContainer,
    success: AppPalette.success,
    successContainer: AppPalette.successContainer,
    onSuccessContainer: AppPalette.onSuccessContainer,
    warning: AppPalette.warning,
    warningContainer: AppPalette.warningContainer,
    onWarningContainer: AppPalette.onWarningContainer,
    info: AppPalette.info,
    infoContainer: AppPalette.infoContainer,
    onInfoContainer: AppPalette.onInfoContainer,
    // Utility
    shadow: AppPalette.shadow,
    scrim: AppPalette.scrim,
    // Legacy compatibility
    scaffold: AppPalette.neutral90,
    border: AppPalette.neutral60,
    icon: AppPalette.neutral20,
    textPrimary: AppPalette.white,
    textSecondary: AppPalette.neutral20,
    textTertiary: AppPalette.neutral40,
    disabled: AppPalette.neutral60,
  );

  // Primary
  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;

  // Secondary
  final Color secondary;
  final Color onSecondary;
  final Color secondaryContainer;
  final Color onSecondaryContainer;

  // Tertiary
  final Color tertiary;
  final Color onTertiary;
  final Color tertiaryContainer;
  final Color onTertiaryContainer;

  // Surface
  final Color surface;
  final Color onSurface;
  final Color surfaceDim;
  final Color surfaceBright;
  final Color surfaceContainerLowest;
  final Color surfaceContainerLow;
  final Color surfaceContainer;
  final Color surfaceContainerHigh;
  final Color surfaceContainerHighest;

  // Outline
  final Color outline;
  final Color outlineVariant;

  // Inverse
  final Color inverseSurface;
  final Color onInverseSurface;
  final Color inversePrimary;

  // Semantic
  final Color error;
  final Color onError;
  final Color errorContainer;
  final Color onErrorContainer;
  final Color success;
  final Color successContainer;
  final Color onSuccessContainer;
  final Color warning;
  final Color warningContainer;
  final Color onWarningContainer;
  final Color info;
  final Color infoContainer;
  final Color onInfoContainer;

  // Utility
  final Color shadow;
  final Color scrim;

  // Legacy compatibility
  final Color scaffold;
  final Color border;
  final Color icon;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color disabled;

  @override
  AppColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? primaryContainer,
    Color? onPrimaryContainer,
    Color? secondary,
    Color? onSecondary,
    Color? secondaryContainer,
    Color? onSecondaryContainer,
    Color? tertiary,
    Color? onTertiary,
    Color? tertiaryContainer,
    Color? onTertiaryContainer,
    Color? surface,
    Color? onSurface,
    Color? surfaceDim,
    Color? surfaceBright,
    Color? surfaceContainerLowest,
    Color? surfaceContainerLow,
    Color? surfaceContainer,
    Color? surfaceContainerHigh,
    Color? surfaceContainerHighest,
    Color? outline,
    Color? outlineVariant,
    Color? inverseSurface,
    Color? onInverseSurface,
    Color? inversePrimary,
    Color? error,
    Color? onError,
    Color? errorContainer,
    Color? onErrorContainer,
    Color? success,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? warning,
    Color? warningContainer,
    Color? onWarningContainer,
    Color? info,
    Color? infoContainer,
    Color? onInfoContainer,
    Color? shadow,
    Color? scrim,
    Color? scaffold,
    Color? border,
    Color? icon,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? disabled,
  }) {
    return AppColors(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      onPrimaryContainer: onPrimaryContainer ?? this.onPrimaryContainer,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      secondaryContainer: secondaryContainer ?? this.secondaryContainer,
      onSecondaryContainer: onSecondaryContainer ?? this.onSecondaryContainer,
      tertiary: tertiary ?? this.tertiary,
      onTertiary: onTertiary ?? this.onTertiary,
      tertiaryContainer: tertiaryContainer ?? this.tertiaryContainer,
      onTertiaryContainer: onTertiaryContainer ?? this.onTertiaryContainer,
      surface: surface ?? this.surface,
      onSurface: onSurface ?? this.onSurface,
      surfaceDim: surfaceDim ?? this.surfaceDim,
      surfaceBright: surfaceBright ?? this.surfaceBright,
      surfaceContainerLowest:
          surfaceContainerLowest ?? this.surfaceContainerLowest,
      surfaceContainerLow: surfaceContainerLow ?? this.surfaceContainerLow,
      surfaceContainer: surfaceContainer ?? this.surfaceContainer,
      surfaceContainerHigh: surfaceContainerHigh ?? this.surfaceContainerHigh,
      surfaceContainerHighest:
          surfaceContainerHighest ?? this.surfaceContainerHighest,
      outline: outline ?? this.outline,
      outlineVariant: outlineVariant ?? this.outlineVariant,
      inverseSurface: inverseSurface ?? this.inverseSurface,
      onInverseSurface: onInverseSurface ?? this.onInverseSurface,
      inversePrimary: inversePrimary ?? this.inversePrimary,
      error: error ?? this.error,
      onError: onError ?? this.onError,
      errorContainer: errorContainer ?? this.errorContainer,
      onErrorContainer: onErrorContainer ?? this.onErrorContainer,
      success: success ?? this.success,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      warning: warning ?? this.warning,
      warningContainer: warningContainer ?? this.warningContainer,
      onWarningContainer: onWarningContainer ?? this.onWarningContainer,
      info: info ?? this.info,
      infoContainer: infoContainer ?? this.infoContainer,
      onInfoContainer: onInfoContainer ?? this.onInfoContainer,
      shadow: shadow ?? this.shadow,
      scrim: scrim ?? this.scrim,
      scaffold: scaffold ?? this.scaffold,
      border: border ?? this.border,
      icon: icon ?? this.icon,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      disabled: disabled ?? this.disabled,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      primaryContainer: Color.lerp(
        primaryContainer,
        other.primaryContainer,
        t,
      )!,
      onPrimaryContainer: Color.lerp(
        onPrimaryContainer,
        other.onPrimaryContainer,
        t,
      )!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t)!,
      secondaryContainer: Color.lerp(
        secondaryContainer,
        other.secondaryContainer,
        t,
      )!,
      onSecondaryContainer: Color.lerp(
        onSecondaryContainer,
        other.onSecondaryContainer,
        t,
      )!,
      tertiary: Color.lerp(tertiary, other.tertiary, t)!,
      onTertiary: Color.lerp(onTertiary, other.onTertiary, t)!,
      tertiaryContainer: Color.lerp(
        tertiaryContainer,
        other.tertiaryContainer,
        t,
      )!,
      onTertiaryContainer: Color.lerp(
        onTertiaryContainer,
        other.onTertiaryContainer,
        t,
      )!,
      surface: Color.lerp(surface, other.surface, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      surfaceDim: Color.lerp(surfaceDim, other.surfaceDim, t)!,
      surfaceBright: Color.lerp(surfaceBright, other.surfaceBright, t)!,
      surfaceContainerLowest: Color.lerp(
        surfaceContainerLowest,
        other.surfaceContainerLowest,
        t,
      )!,
      surfaceContainerLow: Color.lerp(
        surfaceContainerLow,
        other.surfaceContainerLow,
        t,
      )!,
      surfaceContainer: Color.lerp(
        surfaceContainer,
        other.surfaceContainer,
        t,
      )!,
      surfaceContainerHigh: Color.lerp(
        surfaceContainerHigh,
        other.surfaceContainerHigh,
        t,
      )!,
      surfaceContainerHighest: Color.lerp(
        surfaceContainerHighest,
        other.surfaceContainerHighest,
        t,
      )!,
      outline: Color.lerp(outline, other.outline, t)!,
      outlineVariant: Color.lerp(outlineVariant, other.outlineVariant, t)!,
      inverseSurface: Color.lerp(inverseSurface, other.inverseSurface, t)!,
      onInverseSurface: Color.lerp(
        onInverseSurface,
        other.onInverseSurface,
        t,
      )!,
      inversePrimary: Color.lerp(inversePrimary, other.inversePrimary, t)!,
      error: Color.lerp(error, other.error, t)!,
      onError: Color.lerp(onError, other.onError, t)!,
      errorContainer: Color.lerp(errorContainer, other.errorContainer, t)!,
      onErrorContainer: Color.lerp(
        onErrorContainer,
        other.onErrorContainer,
        t,
      )!,
      success: Color.lerp(success, other.success, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      onSuccessContainer: Color.lerp(
        onSuccessContainer,
        other.onSuccessContainer,
        t,
      )!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
      onWarningContainer: Color.lerp(
        onWarningContainer,
        other.onWarningContainer,
        t,
      )!,
      info: Color.lerp(info, other.info, t)!,
      infoContainer: Color.lerp(infoContainer, other.infoContainer, t)!,
      onInfoContainer: Color.lerp(onInfoContainer, other.onInfoContainer, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      scrim: Color.lerp(scrim, other.scrim, t)!,
      scaffold: Color.lerp(scaffold, other.scaffold, t)!,
      border: Color.lerp(border, other.border, t)!,
      icon: Color.lerp(icon, other.icon, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      disabled: Color.lerp(disabled, other.disabled, t)!,
    );
  }
}
