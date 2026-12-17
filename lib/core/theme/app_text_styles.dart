import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Shared font family for the app. Set when a custom font is bundled in
/// `pubspec.yaml`; `null` uses the platform default.
abstract final class AppFonts {
  static const String? family = null;
}

/// M3 Typography scale — aligns with Material Design 3 type system.
/// Apply colors with `.copyWith(color: context.color.textPrimary)` at call site.
@immutable
class AppTextStyles extends ThemeExtension<AppTextStyles> {
  const AppTextStyles();

  // ─────────────────────────────────────────────────────────────────────────
  // Display Styles (Large headlines, hero text)
  // ─────────────────────────────────────────────────────────────────────────

  TextStyle get displayLarge => _base(
    fontSize: 57.sp,
    height: 1.12,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  TextStyle get displayMedium => _base(
    fontSize: 45.sp,
    height: 1.16,
    fontWeight: FontWeight.w400,
  );

  TextStyle get displaySmall => _base(
    fontSize: 36.sp,
    height: 1.22,
    fontWeight: FontWeight.w400,
  );

  // ─────────────────────────────────────────────────────────────────────────
  // Headline Styles (Section headers)
  // ─────────────────────────────────────────────────────────────────────────

  TextStyle get headlineLarge => _base(
    fontSize: 32.sp,
    height: 1.25,
    fontWeight: FontWeight.w400,
  );

  TextStyle get headlineMedium => _base(
    fontSize: 28.sp,
    height: 1.29,
    fontWeight: FontWeight.w400,
  );

  TextStyle get headlineSmall => _base(
    fontSize: 24.sp,
    height: 1.33,
    fontWeight: FontWeight.w400,
  );

  // ─────────────────────────────────────────────────────────────────────────
  // Title Styles (Card titles, app bar titles)
  // ─────────────────────────────────────────────────────────────────────────

  TextStyle get titleLarge => _base(
    fontSize: 22.sp,
    height: 1.27,
    fontWeight: FontWeight.w400,
  );

  TextStyle get titleMedium => _base(
    fontSize: 16.sp,
    height: 1.5,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.15,
  );

  TextStyle get titleSmall => _base(
    fontSize: 14.sp,
    height: 1.43,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
  );

  // ─────────────────────────────────────────────────────────────────────────
  // Body Styles (Main content text)
  // ─────────────────────────────────────────────────────────────────────────

  TextStyle get bodyLarge => _base(
    fontSize: 16.sp,
    height: 1.5,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.5,
  );

  TextStyle get bodyMedium => _base(
    fontSize: 14.sp,
    height: 1.43,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.25,
  );

  TextStyle get bodySmall => _base(
    fontSize: 12.sp,
    height: 1.33,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.4,
  );

  // ─────────────────────────────────────────────────────────────────────────
  // Label Styles (Buttons, chips, tabs, navigation)
  // ─────────────────────────────────────────────────────────────────────────

  TextStyle get labelLarge => _base(
    fontSize: 14.sp,
    height: 1.43,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
  );

  TextStyle get labelMedium => _base(
    fontSize: 12.sp,
    height: 1.33,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
  );

  TextStyle get labelSmall => _base(
    fontSize: 11.sp,
    height: 1.45,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
  );

  // ─────────────────────────────────────────────────────────────────────────
  // Legacy / Utility (kept for backwards compatibility)
  // ─────────────────────────────────────────────────────────────────────────

  /// Alias for headlineLarge (backwards compatibility).
  TextStyle get headingLarge => headlineLarge;

  /// Alias for headlineMedium (backwards compatibility).
  TextStyle get headingMedium => headlineMedium;

  /// Alias for headlineSmall (backwards compatibility).
  TextStyle get headingSmall => headlineSmall;

  /// Button text style - same as labelLarge with 500 weight.
  TextStyle get button => labelLarge;

  /// Link style with underline decoration.
  TextStyle get link => _base(
    fontSize: 14.sp,
    height: 1.43,
    fontWeight: FontWeight.w500,
    decoration: TextDecoration.underline,
  );

  // ─────────────────────────────────────────────────────────────────────────
  // Helper
  // ─────────────────────────────────────────────────────────────────────────

  TextStyle _base({
    required double fontSize,
    required double height,
    required FontWeight fontWeight,
    double letterSpacing = 0,
    TextDecoration? decoration,
  }) {
    final style = TextStyle(
      fontSize: fontSize,
      height: height,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      decoration: decoration,
    );
    const family = AppFonts.family;
    return family == null ? style : style.copyWith(fontFamily: family);
  }

  @override
  AppTextStyles copyWith() => const AppTextStyles();

  @override
  AppTextStyles lerp(ThemeExtension<AppTextStyles>? other, double t) {
    return const AppTextStyles();
  }
}
