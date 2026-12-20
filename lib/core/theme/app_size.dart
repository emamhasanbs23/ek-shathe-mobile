import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Centralised spacing, radii, and sizing constants.
class AppSize {
  AppSize._();

  static double get spaceXxs => 2.sp;
  static double get spaceXs => 4.sp;
  static double get spaceSm => 8.sp;
  static double get spaceMd => 12.sp;
  static double get spaceLg => 16.sp;
  static double get spaceXl => 20.sp;
  static double get space2xl => 24.sp;
  static double get space3xl => 32.sp;
  static double get space4xl => 48.sp;

  /// The one corner radius used across the app: cards, buttons, fields,
  /// chips, dialogs and sheets. Pills and circles stay fully round.
  static double get radius => 12.r;

  static EdgeInsets get pagePadding =>
      EdgeInsets.symmetric(horizontal: spaceLg, vertical: spaceMd);

  static double get iconLg => 32.sp;
  static double get buttonHeight => 48.sp;

  /// Vertical inner padding of text fields (see the input theme).
  static double get fieldPaddingV => 8.sp;

  /// Box for a field's leading/trailing icon; keeps icons from making the
  /// field taller than the text needs.
  static double get fieldIconSlot => 36.sp;
  static double get maxContentWidth => 480.w;

  /// Splash mark size — aligns with native centered splash symbol.
  static double get splashIconHeight => 192.h;
}
