import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:material_ui/material_ui.dart';

/// Surface roles for the "soft canvas" screens (Discover, My Trips, Saved):
/// a tinted page background with raised white cards on top.
extension SurfaceRoles on BuildContext {
  /// Page canvas behind cards and controls.
  Color get pageBackground =>
      isDarkMode ? color.surface : color.surfaceContainer;

  /// Cards, search fields and light icon buttons that sit on the canvas.
  Color get raisedSurface =>
      isDarkMode ? color.surfaceContainerHigh : color.surfaceContainerLowest;

  /// Navy accent for headings and filled controls; lifted in dark mode so it
  /// stays visible on dark surfaces.
  Color get brandAccent =>
      isDarkMode ? color.onPrimaryContainer : color.primary;

  /// Text/icon color on top of [brandAccent].
  Color get onBrandAccent => isDarkMode ? color.primary : color.onPrimary;
}
