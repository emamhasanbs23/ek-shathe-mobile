import 'dart:async';

import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_palette.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/app_date_pickers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_page_header.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Seat limits for the stepper. The API requires at least 2.
const _minSeats = 2;
const _maxSeats = 50;

class CreateTripPage extends ConsumerStatefulWidget {
  const CreateTripPage({super.key});

  @override
  ConsumerState<CreateTripPage> createState() => _CreateTripPageState();
}

class _CreateTripPageState extends ConsumerState<CreateTripPage> {
  final _formKey = GlobalKey<FormState>();
  final _destinationController = TextEditingController();
  final _titleController = TextEditingController();
  final _originController = TextEditingController();
  final _descriptionController = TextEditingController();

  DateTime? _startDate;
  DateTime? _endDate;
  int _seats = 4;
  String? _formError;

  @override
  void dispose() {
    _destinationController.dispose();
    _titleController.dispose();
    _originController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  DateTime get _today => DateUtils.dateOnly(DateTime.now());

  Future<void> _pickStart() async {
    final today = _today;
    final initial = (_startDate != null && !_startDate!.isBefore(today))
        ? _startDate!
        : today;
    final picked = await showAppDatePicker(
      context: context,
      initialDate: initial,
      firstDate: today,
      lastDate: DateTime(today.year + 5),
    );
    if (picked != null) {
      setState(() {
        _startDate = picked;
        if (_endDate != null && _endDate!.isBefore(picked)) {
          _endDate = picked;
        }
      });
    }
  }

  Future<void> _pickEnd() async {
    final today = _today;
    final start = (_startDate != null && !_startDate!.isBefore(today))
        ? _startDate!
        : today;
    final initial = (_endDate != null && !_endDate!.isBefore(start))
        ? _endDate!
        : start;
    final picked = await showAppDatePicker(
      context: context,
      initialDate: initial,
      firstDate: start,
      lastDate: DateTime(start.year + 5),
    );
    if (picked != null) {
      setState(() => _endDate = picked);
    }
  }

  void _swapRoute() {
    unawaited(HapticFeedback.selectionClick());
    final origin = _originController.text;
    _originController.text = _destinationController.text;
    _destinationController.text = origin;
  }

  void _changeSeats(int delta) {
    final next = (_seats + delta).clamp(_minSeats, _maxSeats);
    if (next == _seats) return;
    unawaited(HapticFeedback.selectionClick());
    setState(() => _seats = next);
  }

  /// Opened full screen over the shell; fall back to Discover if there is
  /// nothing to pop (e.g. reached by a deep link).
  void _close() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutePaths.discover);
    }
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    setState(() => _formError = null);
    if (!_formKey.currentState!.validate()) return;
    if (_startDate == null || _endDate == null) {
      setState(() => _formError = context.language.tripsDatesRequired);
      return;
    }

    final dateFormat = DateFormat('yyyy-MM-dd');
    final trip = await ref
        .read(createTripControllerProvider.notifier)
        .submit(
          destination: _destinationController.text.trim(),
          startDate: dateFormat.format(_startDate!),
          endDate: dateFormat.format(_endDate!),
          capacity: _seats,
          title: _titleController.text.trim(),
          description: _descriptionController.text.trim(),
          origin: _originController.text.trim(),
        );

    if (!mounted) return;
    if (trip != null) {
      // Swap this screen for the new trip so Back returns to where the
      // user started, not to an already-submitted form.
      context.pushReplacement(AppRoutePaths.tripDetailPath(trip.id));
      return;
    }

    final err = ref.read(createTripControllerProvider).error;
    setState(() {
      _formError = err is Failure
          ? err.toMessage(context)
          : context.language.errorUnexpected;
    });
  }

  @override
  Widget build(BuildContext context) {
    final language = context.language;
    final creating = ref.watch(createTripControllerProvider).isLoading;
    // Highlight the next date to fill in.
    final nextDate = _startDate == null
        ? 0
        : _endDate == null
        ? 1
        : -1;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: context.isDarkMode
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: context.pageBackground,
        bottomNavigationBar: _SubmitBar(
          label: language.tripsCreateSubmit,
          busy: creating,
          onPressed: creating ? null : _submit,
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: EdgeInsets.only(bottom: AppSize.spaceLg),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            children: [
              TripPageHeader(
                title: language.tripsCreateTitle,
                leading: SquareIconButton(
                  icon: Icons.arrow_back_ios_new_rounded,
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  size: 40.r,
                  onPressed: _close,
                ),
              ),
              _SectionLabel(language.createTripRoute),
              _FormCard(
                child: _RouteFields(
                  originController: _originController,
                  destinationController: _destinationController,
                  onSwap: _swapRoute,
                ),
              ),
              _SectionLabel(language.createTripDates),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: tripPageGutter),
                child: Row(
                  children: [
                    Expanded(
                      child: _DateTile(
                        label: language.createTripStart,
                        value: _startDate,
                        highlighted: nextDate == 0,
                        onTap: creating ? null : _pickStart,
                      ),
                    ),
                    SizedBox(width: AppSize.spaceSm),
                    Expanded(
                      child: _DateTile(
                        label: language.createTripEnd,
                        value: _endDate,
                        highlighted: nextDate == 1,
                        onTap: creating ? null : _pickEnd,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: AppSize.spaceSm),
              _FormCard(
                child: _SeatsRow(
                  seats: _seats,
                  onLess: _seats > _minSeats && !creating
                      ? () => _changeSeats(-1)
                      : null,
                  onMore: _seats < _maxSeats && !creating
                      ? () => _changeSeats(1)
                      : null,
                ),
              ),
              _SectionLabel(language.createTripDetails),
              _FormCard(
                child: Padding(
                  padding: EdgeInsets.all(AppSize.spaceMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _FieldLabel(language.createTripTitle),
                      _BareField(
                        controller: _titleController,
                        hint: language.createTripTitleHint,
                        textInputAction: TextInputAction.next,
                        validator: (value) =>
                            (value == null || value.trim().isEmpty)
                            ? language.createTripTitleRequired
                            : null,
                        capitalization: TextCapitalization.sentences,
                      ),
                      const _Hairline(),
                      SizedBox(height: AppSize.spaceMd),
                      _FieldLabel(language.createTripDescription),
                      _BareField(
                        controller: _descriptionController,
                        hint: language.createTripDescriptionHint,
                        validator: (value) =>
                            (value == null || value.trim().isEmpty)
                            ? language.createTripDescriptionRequired
                            : null,
                        minLines: 3,
                        maxLines: 6,
                        capitalization: TextCapitalization.sentences,
                      ),
                    ],
                  ),
                ),
              ),
              if (_formError != null)
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    tripPageGutter,
                    AppSize.spaceMd,
                    tripPageGutter,
                    0,
                  ),
                  child: _ErrorBanner(message: _formError!),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// Route
// ─────────────────────────────────────────────────────────────────────────

/// From / To fields joined by a dotted rail, with a swap button.
class _RouteFields extends StatelessWidget {
  const _RouteFields({
    required this.originController,
    required this.destinationController,
    required this.onSwap,
  });

  final TextEditingController originController;
  final TextEditingController destinationController;
  final VoidCallback onSwap;

  @override
  Widget build(BuildContext context) {
    final language = context.language;
    final accent = context.brandAccent;

    return Padding(
      padding: EdgeInsets.all(AppSize.spaceMd),
      child: Row(
        children: [
          Expanded(
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Rail: origin ring, dotted line, destination pin.
                  SizedBox(
                    width: 16.w,
                    child: Column(
                      children: [
                        SizedBox(height: 20.h),
                        Container(
                          width: 12.r,
                          height: 12.r,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: accent, width: 2),
                          ),
                        ),
                        const Expanded(child: _DottedLine()),
                        Icon(
                          Icons.location_on_rounded,
                          size: 16.sp,
                          color: AppPalette.accent,
                        ),
                        SizedBox(height: 14.h),
                      ],
                    ),
                  ),
                  SizedBox(width: AppSize.spaceSm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _FieldLabel(language.createTripFrom),
                        _BareField(
                          controller: originController,
                          hint: language.createTripOriginHint,
                          textInputAction: TextInputAction.next,
                          capitalization: TextCapitalization.words,
                          validator: (value) =>
                              (value == null || value.trim().isEmpty)
                              ? language.createTripOriginRequired
                              : null,
                        ),
                        const _Hairline(),
                        SizedBox(height: AppSize.spaceMd),
                        _FieldLabel(language.createTripTo),
                        _BareField(
                          controller: destinationController,
                          hint: language.createTripDestinationHint,
                          textInputAction: TextInputAction.next,
                          capitalization: TextCapitalization.words,
                          validator: (value) =>
                              (value == null || value.trim().isEmpty)
                              ? language.tripsDestinationRequired
                              : null,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: AppSize.spaceSm),
          Tooltip(
            message: language.createTripSwap,
            child: Material(
              color: accent.withValues(alpha: context.isDarkMode ? 0.16 : 0.08),
              borderRadius: BorderRadius.circular(AppSize.radius),
              child: InkWell(
                onTap: onSwap,
                borderRadius: BorderRadius.circular(AppSize.radius),
                child: SizedBox.square(
                  dimension: 40.r,
                  child: Icon(
                    Icons.swap_vert_rounded,
                    color: accent,
                    size: 20.sp,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DottedLine extends StatelessWidget {
  const _DottedLine();

  @override
  Widget build(BuildContext context) {
    // A painter, not a LayoutBuilder: this sits inside IntrinsicHeight,
    // which cannot measure LayoutBuilder.
    return CustomPaint(
      size: Size.infinite,
      painter: _DottedLinePainter(context.color.outlineVariant),
    );
  }
}

class _DottedLinePainter extends CustomPainter {
  _DottedLinePainter(this.color);

  final Color color;

  static const double _dash = 3;
  static const double _gap = 3;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    final x = size.width / 2;
    // Leave a small gap next to the ring and the pin.
    for (var y = _gap; y + _dash <= size.height - _gap; y += _dash + _gap) {
      canvas.drawLine(Offset(x, y), Offset(x, y + _dash), paint);
    }
  }

  @override
  bool shouldRepaint(_DottedLinePainter old) => old.color != color;
}

// ─────────────────────────────────────────────────────────────────────────
// Dates & seats
// ─────────────────────────────────────────────────────────────────────────

class _DateTile extends StatelessWidget {
  const _DateTile({
    required this.label,
    required this.value,
    required this.highlighted,
    required this.onTap,
  });

  final String label;
  final DateTime? value;
  final bool highlighted;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final accent = context.brandAccent;
    final radius = BorderRadius.circular(AppSize.radius);
    final locale = Localizations.localeOf(context).toString();

    return Material(
      color: context.raisedSurface,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: highlighted
            ? BorderSide(color: accent, width: 1.5)
            : BorderSide(color: colors.outlineVariant.withValues(alpha: 0.4)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(AppSize.spaceMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 14.sp,
                    color: accent,
                  ),
                  SizedBox(width: AppSize.spaceXs),
                  Text(
                    label,
                    style: textStyles.labelMedium.copyWith(
                      color: colors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppSize.spaceXs),
              Text(
                value == null
                    ? context.language.tripsPickDate
                    : DateFormat.yMMMd(locale).format(value!),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.w600,
                  color: value == null
                      ? colors.textTertiary
                      : colors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SeatsRow extends StatelessWidget {
  const _SeatsRow({
    required this.seats,
    required this.onLess,
    required this.onMore,
  });

  final int seats;
  final VoidCallback? onLess;
  final VoidCallback? onMore;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;
    final language = context.language;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSize.spaceLg,
        AppSize.spaceMd,
        AppSize.spaceMd,
        AppSize.spaceMd,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  language.createTripSeats,
                  style: textStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.textPrimary,
                  ),
                ),
                Text(
                  language.createTripSeatsHint,
                  style: textStyles.bodySmall.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(AppSize.spaceXs),
            decoration: BoxDecoration(
              color: context.pageBackground,
              borderRadius: BorderRadius.circular(AppSize.radius),
            ),
            child: Row(
              children: [
                _StepButton(
                  icon: Icons.remove_rounded,
                  tooltip: language.createTripSeatsLess,
                  onPressed: onLess,
                ),
                SizedBox(
                  width: 44.w,
                  child: Text(
                    '$seats',
                    textAlign: TextAlign.center,
                    style: textStyles.titleMedium.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.textPrimary,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                _StepButton(
                  icon: Icons.add_rounded,
                  tooltip: language.createTripSeatsMore,
                  filled: true,
                  onPressed: onMore,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.filled = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    final bg = filled ? context.brandAccent : context.raisedSurface;
    final fg = filled ? context.onBrandAccent : context.brandAccent;

    return Tooltip(
      message: tooltip,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 150),
        opacity: enabled ? 1 : 0.4,
        child: Material(
          color: bg,
          borderRadius: BorderRadius.circular(AppSize.radius),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            child: SizedBox.square(
              dimension: 36.r,
              child: Icon(icon, color: fg, size: 20.sp),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────
// Building blocks
// ─────────────────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        tripPageGutter,
        AppSize.spaceLg,
        tripPageGutter,
        AppSize.spaceSm,
      ),
      child: Text(
        label.toUpperCase(),
        style: context.textStyle.labelMedium.copyWith(
          color: context.color.textSecondary,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

class _FormCard extends StatelessWidget {
  const _FormCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: tripPageGutter),
      child: Material(
        color: context.raisedSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.radius),
          side: BorderSide(
            color: context.color.outlineVariant.withValues(alpha: 0.4),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: child,
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: context.textStyle.labelMedium.copyWith(
        color: context.color.textSecondary,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _Hairline extends StatelessWidget {
  const _Hairline();

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 1,
      color: context.color.outlineVariant.withValues(alpha: 0.4),
    );
  }
}

/// Borderless text field that sits inside a form card.
class _BareField extends StatelessWidget {
  const _BareField({
    required this.controller,
    required this.hint,
    this.validator,
    this.textInputAction,
    this.capitalization = TextCapitalization.none,
    this.minLines,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final String hint;
  final FormFieldValidator<String>? validator;
  final TextInputAction? textInputAction;
  final TextCapitalization capitalization;
  final int? minLines;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final textStyles = context.textStyle;

    return TextFormField(
      controller: controller,
      validator: validator,
      textInputAction: textInputAction,
      textCapitalization: capitalization,
      minLines: minLines,
      maxLines: maxLines,
      style: textStyles.bodyLarge.copyWith(
        color: colors.textPrimary,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: textStyles.bodyLarge.copyWith(color: colors.textTertiary),
        isDense: true,
        filled: false,
        contentPadding: EdgeInsets.symmetric(vertical: AppSize.spaceSm),
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        focusedErrorBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    return Container(
      padding: EdgeInsets.all(AppSize.spaceMd),
      decoration: BoxDecoration(
        color: colors.error.withValues(alpha: context.isDarkMode ? 0.2 : 0.08),
        borderRadius: BorderRadius.circular(AppSize.radius),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded, color: colors.error, size: 20.sp),
          SizedBox(width: AppSize.spaceSm),
          Expanded(
            child: Text(
              message,
              style: context.textStyle.bodyMedium.copyWith(color: colors.error),
            ),
          ),
        ],
      ),
    );
  }
}

/// Pinned bottom bar with the primary "Create trip →" button.
class _SubmitBar extends StatelessWidget {
  const _SubmitBar({
    required this.label,
    required this.busy,
    required this.onPressed,
  });

  final String label;
  final bool busy;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.raisedSurface,
        border: Border(
          top: BorderSide(color: colors.outlineVariant.withValues(alpha: 0.4)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            tripPageGutter,
            AppSize.spaceMd,
            tripPageGutter,
            AppSize.spaceMd,
          ),
          child: SizedBox(
            height: AppSize.buttonHeight,
            child: FilledButton(
              onPressed: onPressed,
              style: FilledButton.styleFrom(
                backgroundColor: context.brandAccent,
                foregroundColor: context.onBrandAccent,
                disabledBackgroundColor: context.brandAccent.withValues(
                  alpha: 0.6,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSize.radius),
                ),
              ),
              child: busy
                  ? SizedBox.square(
                      dimension: 20.r,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: context.onBrandAccent,
                      ),
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          label,
                          style: context.textStyle.labelLarge.copyWith(
                            color: context.onBrandAccent,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(width: AppSize.spaceSm),
                        Icon(Icons.arrow_forward_rounded, size: 18.sp),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
