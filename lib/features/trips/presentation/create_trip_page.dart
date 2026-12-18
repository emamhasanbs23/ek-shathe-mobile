import 'dart:async';

import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/widgets/curved_app_bar.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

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
  final _capacityController = TextEditingController(text: '4');

  DateTime? _startDate;
  DateTime? _endDate;
  String? _formError;

  @override
  void dispose() {
    _destinationController.dispose();
    _titleController.dispose();
    _originController.dispose();
    _descriptionController.dispose();
    _capacityController.dispose();
    super.dispose();
  }

  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  Future<void> _pickStart() async {
    final today = _today;
    final initial = (_startDate != null && !_startDate!.isBefore(today))
        ? _startDate!
        : today;
    final picked = await showDatePicker(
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
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: start,
      lastDate: DateTime(start.year + 5),
    );
    if (picked != null) {
      setState(() => _endDate = picked);
    }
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
    setState(() => _formError = null);
    if (!_formKey.currentState!.validate()) return;
    if (_startDate == null || _endDate == null) {
      setState(() => _formError = context.language.tripsDatesRequired);
      return;
    }

    final capacity = int.tryParse(_capacityController.text.trim());
    if (capacity == null || capacity < 2) {
      setState(() => _formError = context.language.tripsCapacityMin);
      return;
    }

    final dateFormat = DateFormat('yyyy-MM-dd');
    final trip = await ref
        .read(createTripControllerProvider.notifier)
        .submit(
          destination: _destinationController.text.trim(),
          startDate: dateFormat.format(_startDate!),
          endDate: dateFormat.format(_endDate!),
          capacity: capacity,
          title: _titleController.text.trim().isEmpty
              ? null
              : _titleController.text.trim(),
          description: _descriptionController.text.trim().isEmpty
              ? null
              : _descriptionController.text.trim(),
          origin: _originController.text.trim().isEmpty
              ? null
              : _originController.text.trim(),
        );

    if (!mounted) return;
    if (trip != null) {
      // Swap this screen for the new trip so Back returns to where the
      // user started, not to an already-submitted form.
      context.pushReplacement(AppRoutePaths.tripDetailPath(trip.id));
      return;
    }

    final state = ref.read(createTripControllerProvider);
    final err = state.error;
    setState(() {
      _formError = err is Failure
          ? err.toMessage(context)
          : context.language.errorUnexpected;
    });
  }

  @override
  Widget build(BuildContext context) {
    final creating = ref.watch(createTripControllerProvider).isLoading;
    final dateFormat = DateFormat.yMMMd();

    return CurvedAppBarScaffold(
      title: context.language.tripsCreateTitle,
      showBackButton: true,
      onBackPressed: _close,
      body: Form(
        key: _formKey,
        child: ListView(
          padding: AppSize.pagePadding,
          children: [
            TextFormField(
              controller: _destinationController,
              decoration: InputDecoration(
                labelText: context.language.tripsDestinationLabel,
              ),
              textInputAction: TextInputAction.next,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return context.language.tripsDestinationRequired;
                }
                return null;
              },
            ),
            SizedBox(height: AppSize.spaceMd),
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: context.language.tripsTitleLabel,
              ),
              textInputAction: TextInputAction.next,
            ),
            SizedBox(height: AppSize.spaceMd),
            TextFormField(
              controller: _originController,
              decoration: InputDecoration(
                labelText: context.language.tripsOriginLabel,
              ),
              textInputAction: TextInputAction.next,
            ),
            SizedBox(height: AppSize.spaceMd),
            TextFormField(
              controller: _descriptionController,
              decoration: InputDecoration(
                labelText: context.language.tripsDescriptionLabel,
              ),
              maxLines: 3,
            ),
            SizedBox(height: AppSize.spaceMd),
            TextFormField(
              controller: _capacityController,
              decoration: InputDecoration(
                labelText: context.language.tripsCapacityLabel,
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                final n = int.tryParse(value?.trim() ?? '');
                if (n == null || n < 2) {
                  return context.language.tripsCapacityMin;
                }
                return null;
              },
            ),
            SizedBox(height: AppSize.spaceMd),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(context.language.tripsStartDateLabel),
              subtitle: Text(
                _startDate == null
                    ? context.language.tripsPickDate
                    : dateFormat.format(_startDate!),
              ),
              trailing: const Icon(Icons.calendar_today),
              onTap: creating ? null : _pickStart,
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(context.language.tripsEndDateLabel),
              subtitle: Text(
                _endDate == null
                    ? context.language.tripsPickDate
                    : dateFormat.format(_endDate!),
              ),
              trailing: const Icon(Icons.calendar_today),
              onTap: creating ? null : _pickEnd,
            ),
            if (_formError != null) ...[
              SizedBox(height: AppSize.spaceMd),
              Text(
                _formError!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            SizedBox(height: AppSize.spaceLg),
            ElevatedButton(
              onPressed: creating ? null : _submit,
              child: creating
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(context.language.tripsCreateSubmit),
            ),
          ],
        ),
      ),
    );
  }
}
