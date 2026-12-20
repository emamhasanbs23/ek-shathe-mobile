import 'package:material_ui/material_ui.dart';

/// Raw palette — tweak brand and neutrals here only.
/// Extended with M3 color roles for comprehensive theming.
abstract final class AppPalette {
  // ─────────────────────────────────────────────────────────────────────────
  // Brand Colors
  // ─────────────────────────────────────────────────────────────────────────

  /// Splash progress indicator tint (brand orange).
  static const progressTint = Color(0xFFFF7900);

  /// Primary navy.
  static const brand = Color(0xFF0B2455);

  /// Accent orange (also usable as secondary emphasis).
  static const accent = Color(0xFFFF7900);

  /// Deep midnight navy for the bottom nav bar (same in light and dark).
  static const navBar = Color(0xFF131A3D);

  /// Tertiary teal (complements navy/orange).
  static const tertiary = Color(0xFF006A6A);

  /// Dark-theme primary stays navy for brand consistency.
  static const brandDark = Color(0xFF0B2455);

  // ─────────────────────────────────────────────────────────────────────────
  // Core Neutrals
  // ─────────────────────────────────────────────────────────────────────────

  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);

  static const neutral10 = Color(0xFFF5F5F7);
  static const neutral20 = Color(0xFFE8E8ED);
  static const neutral40 = Color(0xFF9E9EA7);
  static const neutral60 = Color(0xFF5C5C66);
  static const neutral80 = Color(0xFF313137);
  static const neutral90 = Color(0xFF1B1B1F);

  // ─────────────────────────────────────────────────────────────────────────
  // M3 Surface Container Scale (Light)
  // ─────────────────────────────────────────────────────────────────────────

  static const surfaceContainerLowestLight = Color(0xFFFFFFFF);
  static const surfaceContainerLowLight = Color(0xFFF7F7FA);
  static const surfaceContainerLight = Color(0xFFF1F1F4);
  static const surfaceContainerHighLight = Color(0xFFEBEBEF);
  static const surfaceContainerHighestLight = Color(0xFFE5E5E9);

  // ─────────────────────────────────────────────────────────────────────────
  // M3 Surface Container Scale (Dark)
  // ─────────────────────────────────────────────────────────────────────────

  static const surfaceContainerLowestDark = Color(0xFF0E0E12);
  static const surfaceContainerLowDark = Color(0xFF1B1B1F);
  static const surfaceContainerDark = Color(0xFF1F1F23);
  static const surfaceContainerHighDark = Color(0xFF2A2A2E);
  static const surfaceContainerHighestDark = Color(0xFF353539);

  // ─────────────────────────────────────────────────────────────────────────
  // Surface Variants
  // ─────────────────────────────────────────────────────────────────────────

  static const surfaceDimLight = Color(0xFFDADADE);
  static const surfaceBrightLight = Color(0xFFFAFAFD);
  static const surfaceDimDark = Color(0xFF131316);
  static const surfaceBrightDark = Color(0xFF39393D);

  // ─────────────────────────────────────────────────────────────────────────
  // Outline Colors
  // ─────────────────────────────────────────────────────────────────────────

  static const outlineLight = Color(0xFF757680);
  static const outlineVariantLight = Color(0xFFC5C6D0);
  static const outlineDark = Color(0xFF8F909A);
  static const outlineVariantDark = Color(0xFF45464F);

  // ─────────────────────────────────────────────────────────────────────────
  // Inverse Colors (for snackbars, chips, etc.)
  // ─────────────────────────────────────────────────────────────────────────

  static const inverseSurfaceLight = Color(0xFF303034);
  static const onInverseSurfaceLight = Color(0xFFF2F0F5);
  static const inversePrimaryLight = Color(0xFFB1C5FF);

  static const inverseSurfaceDark = Color(0xFFE4E2E6);
  static const onInverseSurfaceDark = Color(0xFF303034);
  static const inversePrimaryDark = Color(0xFF0B2455);

  // ─────────────────────────────────────────────────────────────────────────
  // Primary Tones (for containers)
  // ─────────────────────────────────────────────────────────────────────────

  static const primaryContainerLight = Color(0xFFD9E2FF);
  static const onPrimaryContainerLight = Color(0xFF001945);
  static const primaryContainerDark = Color(0xFF1D3A6E);
  static const onPrimaryContainerDark = Color(0xFFD9E2FF);

  // ─────────────────────────────────────────────────────────────────────────
  // Secondary Tones (for containers)
  // ─────────────────────────────────────────────────────────────────────────

  static const secondaryContainerLight = Color(0xFFFFDBC9);
  static const onSecondaryContainerLight = Color(0xFF311300);
  static const secondaryContainerDark = Color(0xFF6B3A1D);
  static const onSecondaryContainerDark = Color(0xFFFFDBC9);

  // ─────────────────────────────────────────────────────────────────────────
  // Tertiary Tones (for containers)
  // ─────────────────────────────────────────────────────────────────────────

  static const tertiaryContainerLight = Color(0xFF70F7F6);
  static const onTertiaryContainerLight = Color(0xFF002020);
  static const tertiaryContainerDark = Color(0xFF004F4F);
  static const onTertiaryContainerDark = Color(0xFF70F7F6);

  // ─────────────────────────────────────────────────────────────────────────
  // Semantic Colors
  // ─────────────────────────────────────────────────────────────────────────

  static const success = Color(0xFF2E7D32);
  static const successContainer = Color(0xFFC8E6C9);
  static const onSuccessContainer = Color(0xFF0D3A0F);

  static const error = Color(0xFFC62828);
  static const errorContainer = Color(0xFFFFDAD6);
  static const onErrorContainer = Color(0xFF410002);

  static const warning = Color(0xFFF9A825);
  static const warningContainer = Color(0xFFFFE9B0);
  static const onWarningContainer = Color(0xFF3D2E00);

  static const info = Color(0xFF0277BD);
  static const infoContainer = Color(0xFFCCE5FF);
  static const onInfoContainer = Color(0xFF001D33);

  // ─────────────────────────────────────────────────────────────────────────
  // Shadow & Scrim
  // ─────────────────────────────────────────────────────────────────────────

  static const shadow = Color(0xFF000000);
  static const scrim = Color(0xFF000000);
}
