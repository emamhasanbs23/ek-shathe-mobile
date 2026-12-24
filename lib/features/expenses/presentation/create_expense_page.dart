import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/app_button.dart';
import 'package:ek_shathe_mobile/core/widgets/curved_app_bar.dart';
import 'package:ek_shathe_mobile/core/widgets/member_avatar.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/money_format.dart';
import 'package:ek_shathe_mobile/features/expenses/presentation/riverpod/expense_providers.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_member_dto.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/user_display_name.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/detail_kit.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/trip_page_header.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

/// A shared expense needs at least this many people to split between.
const _minParticipants = 2;

class CreateExpensePage extends ConsumerStatefulWidget {
  const CreateExpensePage({super.key, required this.tripId});

  final int tripId;

  @override
  ConsumerState<CreateExpensePage> createState() => _CreateExpensePageState();
}

class _CreateExpensePageState extends ConsumerState<CreateExpensePage> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  /// Only shared expenses are offered in the app; the API still accepts
  /// PERSONAL, so the type is sent explicitly.
  static const _type = 'SHARED';
  int? _paidBy;
  final Set<int> _participants = {};

  /// Everyone is selected once, when members first load; after that the
  /// selection is the user's (so "Deselect all" sticks).
  bool _initialized = false;

  /// Field errors show only after the first save attempt.
  bool _submitted = false;

  /// Server or unexpected error from the last save.
  String? _formError;

  /// Optional receipt/screenshot kept locally until save.
  Uint8List? _receiptBytes;
  String? _receiptContentType;

  @override
  void initState() {
    super.initState();
    // Shares preview follows the amount as it is typed.
    _amountController.addListener(() => setState(() {}));
    _titleController.addListener(() {
      if (_submitted) setState(() {});
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  String? get _amountPoisha => bdtToPositivePoisha(_amountController.text);

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    final title = _titleController.text.trim();
    final poisha = _amountPoisha;
    final paidBy = _paidBy;
    setState(() {
      _submitted = true;
      _formError = null;
    });
    if (title.isEmpty ||
        poisha == null ||
        paidBy == null ||
        _participants.length < _minParticipants) {
      return;
    }

    final expense = await ref
        .read(expenseActionControllerProvider.notifier)
        .create(
          tripId: widget.tripId,
          title: title,
          amount: poisha,
          paidBy: paidBy,
          type: _type,
          participantUserIds: _participants.toList()..sort(),
          receiptBytes: _receiptBytes,
          receiptContentType: _receiptContentType,
        );
    if (!mounted) return;
    if (expense == null) {
      final err = ref.read(expenseActionControllerProvider).error;
      setState(() {
        _formError = err is Failure
            ? err.message
            : context.language.errorUnexpected;
      });
      return;
    }
    // Replace the form with the detail page so back returns to the list.
    // (`go` would rebuild the stack from the flat route and leave nothing
    // beneath the detail page, giving a black screen on back.)
    context.pushReplacement(
      AppRoutePaths.tripExpenseDetailPath(widget.tripId, expense.id),
    );
  }

  String _contentTypeForPath(String path) {
    final lower = path.toLowerCase();
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.webp')) return 'image/webp';
    return 'image/jpeg';
  }

  Future<void> _pickReceipt(ImageSource source) async {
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
      _receiptBytes = bytes;
      _receiptContentType = _contentTypeForPath(file.path);
    });
  }

  Future<void> _chooseReceiptSource() async {
    if (ref.read(expenseActionControllerProvider).isLoading) return;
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
    await _pickReceipt(source);
  }

  @override
  Widget build(BuildContext context) {
    final detailAsync = ref.watch(tripDetailProvider(widget.tripId));
    final userAsync = ref.watch(currentUserProvider);
    final busy = ref.watch(expenseActionControllerProvider).isLoading;
    final language = context.language;

    final body = detailAsync.when<Widget>(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(
        child: Padding(
          padding: EdgeInsets.all(AppSize.space2xl),
          child: Text(
            error is Failure ? error.toMessage(context) : '$error',
            textAlign: TextAlign.center,
          ),
        ),
      ),
      data: (detail) {
        final currentId = int.tryParse(userAsync.value?.id ?? '');
        // Only active members can pay or share (the API rejects others).
        // Organizer first, then by user id.
        final members =
            detail.members.where((m) => m.status == 'ACTIVE').toList()
              ..sort((a, b) {
                final ao = a.role == 'ORGANIZER' ? 0 : 1;
                final bo = b.role == 'ORGANIZER' ? 0 : 1;
                return ao != bo ? ao - bo : a.userId.compareTo(b.userId);
              });
        final memberIds = [for (final m in members) m.userId];

        if (!_initialized && memberIds.isNotEmpty) {
          _initialized = true;
          _participants.addAll(memberIds);
          _paidBy = memberIds.contains(currentId) ? currentId : memberIds.first;
        }

        return _ExpenseForm(
          members: members,
          currentUserId: currentId,
          titleController: _titleController,
          amountController: _amountController,
          paidBy: _paidBy,
          participants: _participants,
          submitted: _submitted,
          busy: busy,
          onPaidByChanged: (id) => setState(() => _paidBy = id),
          onToggle: (id) => setState(() {
            if (!_participants.remove(id)) _participants.add(id);
          }),
          onToggleAll: () => setState(() {
            if (_participants.length == memberIds.length) {
              _participants.clear();
            } else {
              _participants.addAll(memberIds);
            }
          }),
          receiptBytes: _receiptBytes,
          onAddReceipt: _chooseReceiptSource,
          onRemoveReceipt: () => setState(() {
            _receiptBytes = null;
            _receiptContentType = null;
          }),
        );
      },
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: context.pageBackground,
        body: Column(
          children: [
            CurvedAppBar(
              title: language.expensesCreateTitle,
              showBackButton: true,
              onBackPressed: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  Navigator.of(context).maybePop();
                }
              },
            ),
            Expanded(child: body),
            _SaveBar(
              error: _formError,
              busy: busy,
              onPressed: detailAsync.hasValue && !busy ? _submit : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpenseForm extends StatelessWidget {
  const _ExpenseForm({
    required this.members,
    required this.currentUserId,
    required this.titleController,
    required this.amountController,
    required this.paidBy,
    required this.participants,
    required this.submitted,
    required this.busy,
    required this.onPaidByChanged,
    required this.onToggle,
    required this.onToggleAll,
    required this.receiptBytes,
    required this.onAddReceipt,
    required this.onRemoveReceipt,
  });

  final List<TripMemberDto> members;
  final int? currentUserId;
  final TextEditingController titleController;
  final TextEditingController amountController;
  final int? paidBy;
  final Set<int> participants;
  final bool submitted;
  final bool busy;
  final ValueChanged<int> onPaidByChanged;
  final ValueChanged<int> onToggle;
  final VoidCallback onToggleAll;
  final Uint8List? receiptBytes;
  final VoidCallback onAddReceipt;
  final VoidCallback onRemoveReceipt;

  /// Equal split exactly as the API does it: participants sorted by user id,
  /// leftover poisha go one each to the first ones.
  Map<int, BigInt> _shares() {
    final total = BigInt.tryParse(
      bdtToPositivePoisha(amountController.text) ?? '0',
    )!;
    final ids = participants.toList()..sort();
    if (ids.isEmpty) return const {};
    final n = BigInt.from(ids.length);
    final base = total ~/ n;
    var rem = (total % n).toInt();
    return {
      for (final id in ids) id: base + (rem-- > 0 ? BigInt.one : BigInt.zero),
    };
  }

  /// "Organizer", "You" or "Member" under a name.
  String _roleLabel(BuildContext context, TripMemberDto m) {
    final language = context.language;
    if (m.role == 'ORGANIZER') return language.tripRoleOrganizer;
    if (m.userId == currentUserId) return language.settlementsYouTag;
    return language.tripRoleMember;
  }

  @override
  Widget build(BuildContext context) {
    final language = context.language;
    final colors = context.color;
    final textStyles = context.textStyle;
    final shares = _shares();
    final allSelected = participants.length == members.length;
    final tooFew = participants.length < _minParticipants;

    final titleError = submitted && titleController.text.trim().isEmpty
        ? language.expensesTitleRequired
        : null;
    final amountError =
        submitted && bdtToPositivePoisha(amountController.text) == null
        ? language.expensesAmountRequired
        : null;
    // Before saving, only warn once the user has dropped below the minimum;
    // with too few members on the trip, say so right away.
    final participantsError = members.length < _minParticipants
        ? language.expensesNotEnoughMembers
        : (tooFew ? language.expensesMinParticipants : null);

    return ListView(
      padding: EdgeInsets.fromLTRB(
        tripPageGutter,
        AppSize.spaceLg,
        tripPageGutter,
        AppSize.spaceLg,
      ),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      children: [
        // Title + amount
        GroupCard(
          padding: EdgeInsets.symmetric(horizontal: AppSize.spaceMd),
          dividerIndent: 0,
          children: [
            _LabeledField(
              label: language.expensesTitleLabel,
              child: TextField(
                controller: titleController,
                enabled: !busy,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.next,
                style: textStyles.bodyLarge.copyWith(
                  color: colors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
                decoration: _bareDecoration(
                  context,
                  hint: language.expensesTitleHint,
                  hintStyle: textStyles.bodyLarge,
                ),
              ),
            ),
            _LabeledField(
              label: language.expensesAmountLabel,
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSize.spaceSm,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: context.brandAccent.withValues(
                        alpha: context.isDarkMode ? 0.18 : 0.08,
                      ),
                      borderRadius: BorderRadius.circular(AppSize.radius),
                    ),
                    child: Text(
                      '৳ BDT',
                      style: textStyles.labelMedium.copyWith(
                        color: context.brandAccent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  SizedBox(width: AppSize.spaceMd),
                  Expanded(
                    child: TextField(
                      controller: amountController,
                      enabled: !busy,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^\d{0,9}(\.\d{0,2})?'),
                        ),
                      ],
                      style: textStyles.headlineSmall.copyWith(
                        color: colors.textPrimary,
                        fontWeight: FontWeight.w800,
                      ),
                      decoration: _bareDecoration(
                        context,
                        hint: '0.00',
                        hintStyle: textStyles.headlineSmall.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (titleError != null || amountError != null) ...[
          SizedBox(height: AppSize.spaceSm),
          if (titleError != null) _FieldError(titleError),
          if (amountError != null) _FieldError(amountError),
        ],

        DetailSectionLabel(language.expensesReceiptLabel),
        _ReceiptPicker(
          bytes: receiptBytes,
          enabled: !busy,
          onAdd: onAddReceipt,
          onRemove: onRemoveReceipt,
        ),

        // Paid by
        DetailSectionLabel(language.expensesPaidByLabel),
        _PayerSelector(
          members: members,
          selected: paidBy,
          enabled: !busy,
          roleLabel: (m) => _roleLabel(context, m),
          onChanged: onPaidByChanged,
        ),

        // Split
        DetailSectionLabel(
          language.expensesSplitEquallyLabel,
          trailing: members.isEmpty
              ? null
              : TextButton(
                  onPressed: busy ? null : onToggleAll,
                  style: TextButton.styleFrom(
                    foregroundColor: context.brandAccent,
                    padding: EdgeInsets.symmetric(horizontal: AppSize.spaceXs),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    textStyle: textStyles.labelLarge.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  child: Text(
                    allSelected
                        ? language.expensesDeselectAll
                        : language.expensesSelectAll,
                  ),
                ),
        ),
        GroupCard(
          dividerIndent: 64.w,
          children: [
            for (final m in members)
              _ParticipantRow(
                member: m,
                isMe: m.userId == currentUserId,
                selected: participants.contains(m.userId),
                share: shares[m.userId],
                enabled: !busy,
                onTap: () => onToggle(m.userId),
              ),
          ],
        ),
        if (participantsError != null) ...[
          SizedBox(height: AppSize.spaceSm),
          DetailBanner(
            icon: Icons.group_outlined,
            message: participantsError,
            color: colors.error,
          ),
        ],
      ],
    );
  }
}

/// Optional receipt card: empty prompt, or a preview with change/remove.
class _ReceiptPicker extends StatelessWidget {
  const _ReceiptPicker({
    required this.bytes,
    required this.enabled,
    required this.onAdd,
    required this.onRemove,
  });

  final Uint8List? bytes;
  final bool enabled;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final language = context.language;
    final colors = context.color;
    final textStyles = context.textStyle;
    final preview = bytes;

    return GroupCard(
      children: [
        if (preview == null)
          InkWell(
            onTap: enabled ? onAdd : null,
            child: Padding(
              padding: EdgeInsets.all(AppSize.spaceMd),
              child: Row(
                children: [
                  TintedIcon(
                    icon: Icons.add_a_photo_outlined,
                    color: context.brandAccent,
                    size: 40.r,
                  ),
                  SizedBox(width: AppSize.spaceMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          language.expensesReceiptAdd,
                          style: textStyles.bodyLarge.copyWith(
                            color: colors.textPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          language.expensesReceiptHint,
                          style: textStyles.bodySmall.copyWith(
                            color: colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          Padding(
            padding: EdgeInsets.all(AppSize.spaceMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSize.radius),
                  child: Image.memory(
                    preview,
                    height: 160.h,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: AppSize.spaceSm),
                Row(
                  children: [
                    TextButton(
                      onPressed: enabled ? onAdd : null,
                      child: Text(language.expensesReceiptChange),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: enabled ? onRemove : null,
                      child: Text(language.expensesReceiptRemove),
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}

InputDecoration _bareDecoration(
  BuildContext context, {
  required String hint,
  TextStyle? hintStyle,
}) {
  return InputDecoration(
    hintText: hint,
    hintStyle: hintStyle?.copyWith(color: context.color.textTertiary),
    isDense: true,
    filled: false,
    contentPadding: EdgeInsets.zero,
    border: InputBorder.none,
    enabledBorder: InputBorder.none,
    focusedBorder: InputBorder.none,
    disabledBorder: InputBorder.none,
    errorBorder: InputBorder.none,
    focusedErrorBorder: InputBorder.none,
  );
}

/// Small label above a borderless field, inside the title/amount card.
class _LabeledField extends StatelessWidget {
  const _LabeledField({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSize.spaceMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: context.textStyle.labelMedium.copyWith(
              color: context.color.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: AppSize.spaceSm),
          child,
        ],
      ),
    );
  }
}

class _FieldError extends StatelessWidget {
  const _FieldError(this.message);

  final String message;

  @override
  Widget build(BuildContext context) {
    final color = context.color.error;
    return Padding(
      padding: EdgeInsets.only(
        left: AppSize.spaceXs,
        top: AppSize.spaceXxs,
        bottom: AppSize.spaceXxs,
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded, size: 16.sp, color: color),
          SizedBox(width: AppSize.spaceXs),
          Expanded(
            child: Text(
              message,
              style: context.textStyle.bodySmall.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Avatar, name and a small subtitle line.
class _MemberLabel extends StatelessWidget {
  const _MemberLabel({required this.member, required this.subtitle});

  final TripMemberDto member;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final name = userDisplayName(member.userId, userName: member.userName);
    return Row(
      children: [
        MemberAvatar(name: name, imageUrl: member.avatarUrl, size: 36),
        SizedBox(width: AppSize.spaceMd),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyle.bodyLarge.copyWith(
                  color: context.color.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyle.bodySmall.copyWith(
                  color: context.color.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Payer field: a card showing the selected member that opens a floating
/// list of members right below it.
class _PayerSelector extends StatefulWidget {
  const _PayerSelector({
    required this.members,
    required this.selected,
    required this.enabled,
    required this.roleLabel,
    required this.onChanged,
  });

  final List<TripMemberDto> members;
  final int? selected;
  final bool enabled;
  final String Function(TripMemberDto) roleLabel;
  final ValueChanged<int> onChanged;

  @override
  State<_PayerSelector> createState() => _PayerSelectorState();
}

class _PayerSelectorState extends State<_PayerSelector> {
  final _overlay = OverlayPortalController();
  final _link = LayerLink();
  double _width = 0;

  void _toggle() {
    FocusScope.of(context).unfocus();
    setState(_overlay.toggle);
  }

  void _close() {
    if (_overlay.isShowing) setState(_overlay.hide);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final open = _overlay.isShowing;
    final radius = BorderRadius.circular(AppSize.radius);
    final current = widget.members
        .where((m) => m.userId == widget.selected)
        .firstOrNull;

    return CompositedTransformTarget(
      link: _link,
      child: OverlayPortal(
        controller: _overlay,
        overlayChildBuilder: (_) => Stack(
          children: [
            // Tap anywhere else to close.
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _close,
              ),
            ),
            CompositedTransformFollower(
              link: _link,
              targetAnchor: Alignment.bottomLeft,
              offset: Offset(0, AppSize.spaceXs),
              child: SizedBox(
                width: _width,
                child: _PayerMenu(
                  members: widget.members,
                  selected: widget.selected,
                  roleLabel: widget.roleLabel,
                  onSelected: (id) {
                    widget.onChanged(id);
                    _close();
                  },
                ),
              ),
            ),
          ],
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            _width = constraints.maxWidth;
            return Material(
              color: context.raisedSurface,
              shape: RoundedRectangleBorder(
                borderRadius: radius,
                side: open
                    ? BorderSide(color: context.brandAccent, width: 1.5)
                    : BorderSide(
                        color: colors.outlineVariant.withValues(alpha: 0.4),
                      ),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: widget.enabled && widget.members.isNotEmpty
                    ? _toggle
                    : null,
                child: Padding(
                  padding: EdgeInsets.all(AppSize.spaceMd),
                  child: Row(
                    children: [
                      Expanded(
                        child: current == null
                            ? const SizedBox.shrink()
                            : _MemberLabel(
                                member: current,
                                subtitle: widget.roleLabel(current),
                              ),
                      ),
                      AnimatedRotation(
                        turns: open ? 0.5 : 0,
                        duration: const Duration(milliseconds: 180),
                        child: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: context.brandAccent,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _PayerMenu extends StatelessWidget {
  const _PayerMenu({
    required this.members,
    required this.selected,
    required this.roleLabel,
    required this.onSelected,
  });

  final List<TripMemberDto> members;
  final int? selected;
  final String Function(TripMemberDto) roleLabel;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSize.radius);
    return Material(
      color: context.raisedSurface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(
          color: context.color.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      shadowColor: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(
                alpha: context.isDarkMode ? 0.4 : 0.1,
              ),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: 280.h),
          child: ListView(
            padding: EdgeInsets.all(AppSize.spaceXs),
            shrinkWrap: true,
            children: [
              for (final m in members)
                _PayerOption(
                  member: m,
                  subtitle: roleLabel(m),
                  selected: m.userId == selected,
                  onTap: () => onSelected(m.userId),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PayerOption extends StatelessWidget {
  const _PayerOption({
    required this.member,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final TripMemberDto member;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSize.radius);
    return Material(
      color: selected
          ? context.brandAccent.withValues(
              alpha: context.isDarkMode ? 0.18 : 0.06,
            )
          : Colors.transparent,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSize.spaceSm,
            vertical: AppSize.spaceSm,
          ),
          child: Row(
            children: [
              Expanded(
                child: _MemberLabel(member: member, subtitle: subtitle),
              ),
              if (selected)
                Icon(
                  Icons.check_rounded,
                  size: 20.sp,
                  color: context.brandAccent,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ParticipantRow extends StatelessWidget {
  const _ParticipantRow({
    required this.member,
    required this.isMe,
    required this.selected,
    required this.share,
    required this.enabled,
    required this.onTap,
  });

  final TripMemberDto member;
  final bool isMe;
  final bool selected;

  /// This member's part of the amount; null when not selected.
  final BigInt? share;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final language = context.language;
    final shareLabel = language.expensesShareAmount(
      poishaToBdtDisplay((share ?? BigInt.zero).toString()),
    );
    final subtitle = isMe
        ? '${language.settlementsYouTag} · $shareLabel'
        : shareLabel;

    return InkWell(
      onTap: enabled ? onTap : null,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSize.spaceMd,
          AppSize.spaceMd,
          AppSize.spaceXs,
          AppSize.spaceMd,
        ),
        child: Row(
          children: [
            Expanded(
              child: AnimatedOpacity(
                opacity: selected ? 1 : 0.55,
                duration: const Duration(milliseconds: 150),
                child: _MemberLabel(member: member, subtitle: subtitle),
              ),
            ),
            Checkbox(
              value: selected,
              onChanged: enabled ? (_) => onTap() : null,
              activeColor: context.brandAccent,
              checkColor: context.onBrandAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4.r),
              ),
              side: BorderSide(color: context.color.outlineVariant, width: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}

/// White bottom bar with the full-width save button; shows a save error.
class _SaveBar extends StatelessWidget {
  const _SaveBar({
    required this.error,
    required this.busy,
    required this.onPressed,
  });

  final String? error;
  final bool busy;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.raisedSurface,
        border: Border(
          top: BorderSide(
            color: context.color.outlineVariant.withValues(alpha: 0.4),
          ),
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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (error != null) ...[
                _FieldError(error!),
                SizedBox(height: AppSize.spaceSm),
              ],
              AppButton(
                label: context.language.expensesCreateSubmit,
                busy: busy,
                onPressed: onPressed,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
