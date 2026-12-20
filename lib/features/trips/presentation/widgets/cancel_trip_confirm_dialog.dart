import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Asks the organizer to confirm before cancelling a trip. Resolves to
/// `true` only when the user taps confirm.
Future<bool> showCancelTripConfirmDialog(BuildContext context) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => const _CancelTripConfirmDialog(),
  );
  return confirmed ?? false;
}

class _CancelTripConfirmDialog extends StatelessWidget {
  const _CancelTripConfirmDialog();

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;

    return Dialog(
      backgroundColor: colors.surface,
      surfaceTintColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: AppSize.space2xl),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSize.radius),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSize.space2xl,
          AppSize.space2xl,
          AppSize.space2xl,
          AppSize.spaceLg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64.sp,
              height: 64.sp,
              decoration: BoxDecoration(
                color: colors.errorContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.event_busy_rounded,
                size: 32.sp,
                color: colors.error,
              ),
            ),
            SizedBox(height: AppSize.spaceLg),
            Text(
              language.cancelTripDialogTitle,
              textAlign: TextAlign.center,
              style: textStyles.titleLarge.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.textPrimary,
              ),
            ),
            SizedBox(height: AppSize.spaceSm),
            Text(
              language.cancelTripDialogMessage,
              textAlign: TextAlign.center,
              style: textStyles.bodyMedium.copyWith(
                color: colors.textSecondary,
                height: 1.45,
              ),
            ),
            SizedBox(height: AppSize.space2xl),
            SizedBox(
              width: double.infinity,
              height: AppSize.buttonHeight,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: FilledButton.styleFrom(
                  backgroundColor: colors.error,
                  foregroundColor: colors.onError,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSize.radius),
                  ),
                ),
                child: Text(
                  language.cancelTripDialogConfirm,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
            SizedBox(height: AppSize.spaceSm),
            SizedBox(
              width: double.infinity,
              height: AppSize.buttonHeight,
              child: OutlinedButton(
                onPressed: () => Navigator.of(context).pop(false),
                style: OutlinedButton.styleFrom(
                  foregroundColor: colors.textPrimary,
                  side: BorderSide(color: colors.outlineVariant),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSize.radius),
                  ),
                ),
                child: Text(
                  language.cancelTripDialogKeep,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
