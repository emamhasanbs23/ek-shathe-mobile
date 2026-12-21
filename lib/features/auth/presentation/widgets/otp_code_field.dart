import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// One box per digit for a one-time code.
///
/// A single invisible [TextField] sits on top of the boxes and does the
/// typing, so paste, keyboard code suggestions and backspace all work as in
/// a normal field. The boxes only draw its text.
class OtpCodeField extends StatefulWidget {
  const OtpCodeField({
    required this.controller,
    this.length = 6,
    this.enabled = true,
    this.autofocus = true,
    this.validator,
    this.onCompleted,
    super.key,
  });

  final TextEditingController controller;
  final int length;
  final bool enabled;
  final bool autofocus;
  final FormFieldValidator<String>? validator;

  /// Called when the last digit is entered.
  final ValueChanged<String>? onCompleted;

  @override
  State<OtpCodeField> createState() => _OtpCodeFieldState();
}

class _OtpCodeFieldState extends State<OtpCodeField> {
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_rebuild);
    widget.controller.addListener(_rebuild);
  }

  @override
  void didUpdateWidget(OtpCodeField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_rebuild);
      widget.controller.addListener(_rebuild);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_rebuild);
    _focusNode
      ..removeListener(_rebuild)
      ..dispose();
    super.dispose();
  }

  void _rebuild() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      initialValue: widget.controller.text,
      validator: (_) => widget.validator?.call(widget.controller.text),
      builder: (field) {
        final colors = context.color;
        final code = widget.controller.text;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final gap = AppSize.spaceSm;
                final boxWidth =
                    (constraints.maxWidth - gap * (widget.length - 1)) /
                    widget.length;
                final boxHeight = (boxWidth * 1.2).clamp(44.0, 64.0.h);

                return SizedBox(
                  height: boxHeight,
                  child: Stack(
                    children: [
                      Row(
                        children: [
                          for (var i = 0; i < widget.length; i++) ...[
                            if (i > 0) SizedBox(width: gap),
                            _DigitBox(
                              width: boxWidth,
                              digit: i < code.length ? code[i] : '',
                              // Highlight where the next digit goes (or the
                              // last box once full).
                              active:
                                  _focusNode.hasFocus &&
                                  (i == code.length ||
                                      (code.length == widget.length &&
                                          i == widget.length - 1)),
                              hasError: field.hasError,
                              enabled: widget.enabled,
                            ),
                          ],
                        ],
                      ),
                      Positioned.fill(
                        child: Opacity(
                          opacity: 0,
                          child: TextField(
                            controller: widget.controller,
                            focusNode: _focusNode,
                            enabled: widget.enabled,
                            autofocus: widget.autofocus,
                            showCursor: false,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.done,
                            autofillHints: const [AutofillHints.oneTimeCode],
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(widget.length),
                            ],
                            decoration: const InputDecoration.collapsed(
                              hintText: null,
                            ),
                            onChanged: (value) {
                              field.didChange(value);
                              if (value.length == widget.length) {
                                widget.onCompleted?.call(value);
                              }
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            if (field.hasError) ...[
              SizedBox(height: AppSize.spaceSm),
              Text(
                field.errorText!,
                style: context.textStyle.bodySmall.copyWith(
                  color: colors.error,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _DigitBox extends StatelessWidget {
  const _DigitBox({
    required this.width,
    required this.digit,
    required this.active,
    required this.hasError,
    required this.enabled,
  });

  final double width;
  final String digit;
  final bool active;
  final bool hasError;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final borderColor = hasError
        ? colors.error
        : active
        ? context.brandAccent
        : colors.outlineVariant;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: width,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: context.isDarkMode
            ? colors.surfaceContainerHigh
            : colors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSize.radius),
        border: Border.all(
          color: enabled ? borderColor : borderColor.withValues(alpha: 0.5),
          width: active || hasError ? 1.5 : 1,
        ),
      ),
      child: Text(
        digit,
        style: context.textStyle.titleLarge.copyWith(
          color: colors.textPrimary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
