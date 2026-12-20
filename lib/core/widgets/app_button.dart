import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// The app's one text button: 48px tall, standard radius, bold label, no
/// icon. Shows a spinner instead of the label while [busy].
///
/// - Filled (default): [color] fill, navy accent when null.
/// - [outlined]: [color] text and border; with no [color] it is the neutral
///   secondary button (dark text, light grey border), e.g. "Cancel".
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color,
    this.busy = false,
    this.outlined = false,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color? color;
  final bool busy;
  final bool outlined;

  /// Full width when true; otherwise sized to the label.
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSize.radius),
    );
    final padding = EdgeInsets.symmetric(horizontal: AppSize.space2xl);

    final Widget button;
    if (outlined) {
      final fg = color ?? colors.textPrimary;
      final side = color == null
          ? colors.outlineVariant
          : color!.withValues(alpha: 0.5);
      button = OutlinedButton(
        onPressed: busy ? null : onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: fg,
          disabledForegroundColor: fg.withValues(alpha: 0.4),
          side: BorderSide(color: side),
          shape: shape,
          padding: padding,
        ),
        child: _content(context, fg),
      );
    } else {
      final bg = color ?? context.brandAccent;
      final fg = color == null ? context.onBrandAccent : Colors.white;
      button = FilledButton(
        onPressed: busy ? null : onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: fg,
          // Keep full color while busy so the spinner reads.
          disabledBackgroundColor: bg.withValues(alpha: busy ? 1 : 0.4),
          disabledForegroundColor: fg.withValues(alpha: busy ? 1 : 0.8),
          shape: shape,
          padding: padding,
        ),
        child: _content(context, fg),
      );
    }

    return SizedBox(
      width: expand ? double.infinity : null,
      height: AppSize.buttonHeight,
      child: button,
    );
  }

  Widget _content(BuildContext context, Color fg) {
    if (busy) {
      return SizedBox.square(
        dimension: 18.r,
        child: CircularProgressIndicator(strokeWidth: 2, color: fg),
      );
    }
    return Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      // Color comes from the button's (disabled) foreground.
      style: context.textStyle.labelLarge.copyWith(fontWeight: FontWeight.w700),
    );
  }
}
