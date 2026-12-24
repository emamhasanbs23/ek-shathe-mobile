import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/app_button.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class MarkPaidProof {
  const MarkPaidProof({required this.bytes, required this.contentType});

  final Uint8List bytes;
  final String contentType;
}

/// Bottom sheet for marking a transfer paid, with an optional proof photo.
Future<({bool confirmed, MarkPaidProof? proof})?> showMarkPaidSheet(
  BuildContext context,
) {
  return showModalBottomSheet<({bool confirmed, MarkPaidProof? proof})>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => const _MarkPaidSheet(),
  );
}

class _MarkPaidSheet extends StatefulWidget {
  const _MarkPaidSheet();

  @override
  State<_MarkPaidSheet> createState() => _MarkPaidSheetState();
}

class _MarkPaidSheetState extends State<_MarkPaidSheet> {
  Uint8List? _bytes;
  String? _contentType;

  String _contentTypeForPath(String path) {
    final lower = path.toLowerCase();
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.webp')) return 'image/webp';
    return 'image/jpeg';
  }

  Future<void> _pick(ImageSource source) async {
    final file = await ImagePicker().pickImage(
      source: source,
      maxWidth: 2048,
      maxHeight: 2048,
      imageQuality: 85,
    );
    if (file == null) return;
    final bytes = await file.readAsBytes();
    if (!mounted) return;
    setState(() {
      _bytes = bytes;
      _contentType = _contentTypeForPath(file.path);
    });
  }

  Future<void> _chooseSource() async {
    final language = context.language;
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_camera_outlined),
                title: Text(language.expensesReceiptCamera),
                onTap: () => Navigator.of(sheetContext).pop(ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: Text(language.expensesReceiptGallery),
                onTap: () =>
                    Navigator.of(sheetContext).pop(ImageSource.gallery),
              ),
            ],
          ),
        );
      },
    );
    if (source == null || !mounted) return;
    await _pick(source);
  }

  @override
  Widget build(BuildContext context) {
    final language = context.language;
    final colors = context.color;
    final preview = _bytes;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSize.spaceLg,
          0,
          AppSize.spaceLg,
          AppSize.spaceLg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              language.settlementsMarkPaidTitle,
              style: context.textStyle.titleMedium.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.textPrimary,
              ),
            ),
            SizedBox(height: AppSize.spaceSm),
            Text(
              language.settlementsProofHint,
              style: context.textStyle.bodyMedium.copyWith(
                color: colors.textSecondary,
              ),
            ),
            SizedBox(height: AppSize.spaceMd),
            Text(
              language.settlementsProofLabel,
              style: context.textStyle.labelMedium.copyWith(
                color: colors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: AppSize.spaceSm),
            if (preview == null)
              OutlinedButton.icon(
                onPressed: _chooseSource,
                icon: const Icon(Icons.add_a_photo_outlined),
                label: Text(language.settlementsProofAdd),
              )
            else ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(AppSize.radius),
                child: Image.memory(preview, height: 140.h, fit: BoxFit.cover),
              ),
              Row(
                children: [
                  TextButton(
                    onPressed: _chooseSource,
                    child: Text(language.settlementsProofChange),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () => setState(() {
                      _bytes = null;
                      _contentType = null;
                    }),
                    child: Text(language.settlementsProofRemove),
                  ),
                ],
              ),
            ],
            SizedBox(height: AppSize.spaceMd),
            AppButton(
              label: language.settlementsMarkPaidConfirm,
              onPressed: () {
                final bytes = _bytes;
                final contentType = _contentType;
                Navigator.of(context).pop((
                  confirmed: true,
                  proof: bytes != null && contentType != null
                      ? MarkPaidProof(bytes: bytes, contentType: contentType)
                      : null,
                ));
              },
            ),
            SizedBox(height: AppSize.spaceSm),
            AppButton(
              label: language.commonCancel,
              outlined: true,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}

void showProofImage(BuildContext context, String url) {
  showDialog<void>(
    context: context,
    builder: (dialogContext) {
      return Dialog(
        insetPadding: EdgeInsets.all(AppSize.spaceLg),
        backgroundColor: Colors.black,
        child: Stack(
          children: [
            InteractiveViewer(
              child: Image.network(
                url,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
            ),
            Positioned(
              top: 4,
              right: 4,
              child: IconButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                icon: const Icon(Icons.close_rounded, color: Colors.white),
              ),
            ),
          ],
        ),
      );
    },
  );
}
