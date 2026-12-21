import 'package:ek_shathe_mobile/core/theme/app_assets.dart';
import 'package:ek_shathe_mobile/core/theme/app_palette.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Shared layout for the sign in and sign up screens: logo and soft
/// decorative rings on white, a navy section with rounded top corners below,
/// and the form card sitting across the navy edge, then a footer link.
class AuthShell extends StatelessWidget {
  const AuthShell({
    super.key,
    required this.title,
    required this.subtitle,
    required this.form,
    required this.footer,
  });

  final String title;
  final String subtitle;
  final Widget form;
  final Widget footer;

  /// Navy section behind the card (same navy as the app bars).
  static Color background(BuildContext context) =>
      context.isDarkMode ? AppPalette.navBar : context.color.primary;

  @override
  Widget build(BuildContext context) {
    final insets = MediaQuery.paddingOf(context);
    final logoTop = insets.top + AppSize.spaceLg;
    final logoHeight = 160.h;
    final cardTop = logoTop + logoHeight + AppSize.spaceMd;
    // The navy section starts this far into the card.
    final navyTop = cardTop + 56.h;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Dark status icons over the white top.
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        // Stays white in dark mode too: the logo is drawn for white.
        backgroundColor: Colors.white,
        body: LayoutBuilder(
          builder: (context, viewport) => SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: ConstrainedBox(
              // Navy always reaches the bottom of the screen.
              constraints: BoxConstraints(minHeight: viewport.maxHeight),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: _Backdrop(navyTop: navyTop, topInset: insets.top),
                  ),
                  Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: AppSize.maxContentWidth,
                      ),
                      child: Column(
                        children: [
                          SizedBox(height: logoTop),
                          Image.asset(
                            AppAssets.appLogo,
                            height: logoHeight,
                            fit: BoxFit.contain,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSize.spaceLg,
                            ),
                            child: _FormCard(
                              title: title,
                              subtitle: subtitle,
                              child: form,
                            ),
                          ),
                          SizedBox(height: AppSize.spaceXs),
                          footer,
                          SizedBox(height: insets.bottom + AppSize.spaceXl),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// White top with faint rings, navy below [navyTop] with rounded top corners.
class _Backdrop extends StatelessWidget {
  const _Backdrop({required this.navyTop, required this.topInset});

  final double navyTop;
  final double topInset;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: topInset - 80.r,
          right: -100.r,
          child: _Ring(
            size: 260.r,
            color: AppPalette.brand.withValues(alpha: 0.04),
          ),
        ),
        Positioned(
          top: navyTop - 170.r,
          right: -70.r,
          child: _Ring(
            size: 220.r,
            color: AppPalette.accent.withValues(alpha: 0.07),
          ),
        ),
        Positioned(
          top: navyTop - 140.r,
          left: -90.r,
          child: _Ring(
            size: 200.r,
            color: AppPalette.brand.withValues(alpha: 0.03),
          ),
        ),
        Positioned(
          top: navyTop,
          left: 0,
          right: 0,
          bottom: 0,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AuthShell.background(context),
              borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
            ),
          ),
        ),
      ],
    );
  }
}

class _Ring extends StatelessWidget {
  const _Ring({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 28.r),
      ),
    );
  }
}

class _FormCard extends StatelessWidget {
  const _FormCard({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    return Container(
      padding: EdgeInsets.all(AppSize.spaceXl),
      decoration: BoxDecoration(
        color: context.raisedSurface,
        borderRadius: BorderRadius.circular(AppSize.radius),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            title,
            style: textStyles.headlineSmall.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.4,
              color: context.brandAccent,
            ),
          ),
          SizedBox(height: AppSize.spaceXxs),
          Text(
            subtitle,
            style: textStyles.bodyMedium.copyWith(color: colors.textSecondary),
          ),
          SizedBox(height: AppSize.spaceLg),
          child,
        ],
      ),
    );
  }
}

/// Small label above a filled field with a leading icon.
class AuthField extends StatelessWidget {
  const AuthField({
    super.key,
    required this.label,
    required this.controller,
    required this.icon,
    required this.hint,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.obscureText = false,
    this.suffix,
    this.onFieldSubmitted,
    this.textCapitalization = TextCapitalization.none,
    this.enabled = true,
    this.inputFormatters,
  });

  final String label;
  final TextEditingController controller;
  final IconData icon;
  final String hint;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final bool obscureText;
  final Widget? suffix;
  final ValueChanged<String>? onFieldSubmitted;
  final TextCapitalization textCapitalization;
  final bool enabled;
  final List<TextInputFormatter>? inputFormatters;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final radius = BorderRadius.circular(AppSize.radius);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textStyles.labelMedium.copyWith(
            color: colors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: AppSize.spaceSm),
        TextFormField(
          controller: controller,
          enabled: enabled,
          validator: validator,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          autofillHints: autofillHints,
          obscureText: obscureText,
          onFieldSubmitted: onFieldSubmitted,
          textCapitalization: textCapitalization,
          inputFormatters: inputFormatters,
          style: textStyles.bodyLarge.copyWith(
            color: colors.textPrimary,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: context.isDarkMode
                ? colors.surfaceContainerHigh
                : colors.surfaceContainer,
            prefixIcon: Padding(
              padding: EdgeInsets.only(
                left: AppSize.spaceMd,
                right: AppSize.spaceSm,
              ),
              child: Icon(icon, size: 20.sp, color: colors.textSecondary),
            ),
            suffixIcon: suffix == null
                ? null
                : Padding(
                    padding: EdgeInsets.only(right: AppSize.spaceXs),
                    child: suffix,
                  ),
            border: OutlineInputBorder(
              borderRadius: radius,
              borderSide: BorderSide(color: colors.outlineVariant),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: radius,
              borderSide: BorderSide(color: colors.outlineVariant),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: radius,
              borderSide: BorderSide(
                color: colors.outlineVariant.withValues(alpha: 0.5),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: radius,
              borderSide: BorderSide(color: context.brandAccent, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: radius,
              borderSide: BorderSide(color: colors.error),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: radius,
              borderSide: BorderSide(color: colors.error, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}

/// Eye toggle for password fields.
class AuthPasswordToggle extends StatelessWidget {
  const AuthPasswordToggle({
    super.key,
    required this.obscured,
    required this.onPressed,
  });

  final bool obscured;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      // Fits the field's icon slot so the password field is as tall as the
      // others.
      padding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
      constraints: BoxConstraints.tightFor(
        width: AppSize.fieldIconSlot,
        height: AppSize.fieldIconSlot,
      ),
      icon: Icon(
        obscured ? Icons.visibility_outlined : Icons.visibility_off_outlined,
        size: 20.sp,
        color: context.color.textSecondary,
      ),
    );
  }
}

/// "Don't have an account? Create account" on the navy page.
class AuthFooterLink extends StatelessWidget {
  const AuthFooterLink({
    super.key,
    required this.prompt,
    required this.action,
    required this.onTap,
  });

  final String prompt;
  final String action;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final style = context.textStyle.bodyMedium;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSize.spaceXl),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            '$prompt ',
            style: style.copyWith(color: Colors.white.withValues(alpha: 0.8)),
          ),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: AppSize.spaceSm),
              child: Text(
                action,
                style: style.copyWith(
                  color: AppPalette.accent,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
