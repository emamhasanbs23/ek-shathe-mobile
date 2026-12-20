import 'dart:async';

import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Keyword search box that reports changes after a short debounce so the
/// list is not re-queried on every keystroke. Clearing reports immediately.
class TripSearchField extends StatefulWidget {
  const TripSearchField({
    super.key,
    required this.hintText,
    required this.onChanged,
    this.initialValue = '',
    this.debounce = const Duration(milliseconds: 400),
  });

  final String hintText;
  final String initialValue;
  final Duration debounce;
  final ValueChanged<String> onChanged;

  @override
  State<TripSearchField> createState() => _TripSearchFieldState();
}

class _TripSearchFieldState extends State<TripSearchField> {
  late final TextEditingController _controller;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void didUpdateWidget(TripSearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The filter was reset from outside (e.g. "Clear filters").
    if (widget.initialValue != oldWidget.initialValue &&
        widget.initialValue.trim() != _controller.text.trim()) {
      _timer?.cancel();
      _controller.text = widget.initialValue;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onTextChanged(String value) {
    _timer?.cancel();
    _timer = Timer(widget.debounce, () => widget.onChanged(value));
  }

  void _submit(String value) {
    _timer?.cancel();
    widget.onChanged(value);
  }

  void _clear() {
    _timer?.cancel();
    _controller.clear();
    widget.onChanged('');
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final radius = BorderRadius.circular(AppSize.radius);
    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: color, width: width),
        );

    // Fixed height so it lines up with the square buttons beside it.
    return SizedBox(
      height: AppSize.buttonHeight,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: colors.shadow.withValues(
                alpha: context.isDarkMode ? 0.25 : 0.04,
              ),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: TextField(
          controller: _controller,
          onChanged: _onTextChanged,
          onSubmitted: _submit,
          textInputAction: TextInputAction.search,
          maxLength: 100,
          // Fill the fixed height with the text vertically centered.
          expands: true,
          maxLines: null,
          textAlignVertical: TextAlignVertical.center,
          style: context.textStyle.bodyMedium.copyWith(
            color: colors.textPrimary,
          ),
          buildCounter:
              (_, {required currentLength, required isFocused, maxLength}) =>
                  null,
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: context.textStyle.bodyMedium.copyWith(
              color: colors.textTertiary,
            ),
            filled: true,
            fillColor: context.raisedSurface,
            contentPadding: EdgeInsets.zero,
            border: border(colors.outlineVariant.withValues(alpha: 0.4)),
            enabledBorder: border(colors.outlineVariant.withValues(alpha: 0.4)),
            focusedBorder: border(context.brandAccent, 1.5),
            prefixIcon: Padding(
              padding: EdgeInsets.only(
                left: AppSize.spaceMd,
                right: AppSize.spaceSm,
              ),
              child: Icon(
                Icons.search_rounded,
                color: colors.icon,
                size: 20.sp,
              ),
            ),
            prefixIconConstraints: const BoxConstraints(),
            suffixIcon: ValueListenableBuilder<TextEditingValue>(
              valueListenable: _controller,
              builder: (context, value, _) => value.text.isEmpty
                  ? const SizedBox.shrink()
                  : IconButton(
                      tooltip: context.language.tripsSearchClear,
                      icon: Icon(Icons.close, color: colors.icon),
                      onPressed: _clear,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
