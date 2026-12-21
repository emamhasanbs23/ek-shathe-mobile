import 'dart:async';

import 'package:ek_shathe_mobile/core/error/failures.dart';
import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/core/theme/surface_roles.dart';
import 'package:ek_shathe_mobile/core/theme/theme_context_extension.dart';
import 'package:ek_shathe_mobile/core/widgets/app_button.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/widgets/auth_shell.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/widgets/otp_code_field.dart';
import 'package:material_ui/material_ui.dart';

/// Shared "enter the 6-digit code" screen: code boxes, verify button and a
/// resend link with cooldown. Used by sign-up verification and password reset.
class OtpVerificationView extends StatefulWidget {
  const OtpVerificationView({
    required this.title,
    required this.subtitle,
    required this.onSubmit,
    required this.onResend,
    required this.onVerified,
    required this.footer,
    this.resendOnOpen = false,
    super.key,
  });

  final String title;
  final String subtitle;

  /// Checks the code. Returns the failure, or null when it was accepted.
  final Future<Failure?> Function(String code) onSubmit;

  /// Emails a new code. Returns the failure, or null when sent.
  final Future<Failure?> Function() onResend;

  /// Called once after [onSubmit] succeeds (navigate from here).
  final VoidCallback onVerified;

  final Widget footer;

  /// Email a fresh code on open instead of assuming one was just sent.
  final bool resendOnOpen;

  @override
  State<OtpVerificationView> createState() => _OtpVerificationViewState();
}

class _OtpVerificationViewState extends State<OtpVerificationView> {
  static const _codeLength = 6;

  /// Matches the backend's OTP_RESEND_COOLDOWN_SECONDS default.
  static const _resendCooldownSeconds = 60;

  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();
  Timer? _cooldownTimer;
  int _cooldownLeft = 0;
  bool _resending = false;
  bool _submitting = false;
  bool _verified = false;

  @override
  void initState() {
    super.initState();
    if (widget.resendOnOpen) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _resend());
    } else {
      // The previous step just sent a code.
      _startCooldown(notify: false);
    }
  }

  @override
  void dispose() {
    _cooldownTimer?.cancel();
    _codeController.dispose();
    super.dispose();
  }

  void _startCooldown({bool notify = true}) {
    _cooldownTimer?.cancel();
    _cooldownLeft = _resendCooldownSeconds;
    if (notify) setState(() {});
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return timer.cancel();
      setState(() => _cooldownLeft--);
      if (_cooldownLeft <= 0) timer.cancel();
    });
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _submit() async {
    // Typing the last digit auto-submits; ignore a second tap meanwhile.
    if (_submitting || _verified) return;
    if (!_formKey.currentState!.validate()) return;

    setState(() => _submitting = true);
    final failure = await widget.onSubmit(_codeController.text.trim());
    if (!mounted) return;

    if (failure != null) {
      setState(() => _submitting = false);
      _codeController.clear();
      _showMessage(failure.toMessage(context));
      return;
    }
    setState(() {
      _submitting = false;
      _verified = true;
    });
    widget.onVerified();
  }

  Future<void> _resend() async {
    if (_resending || _cooldownLeft > 0) return;
    setState(() => _resending = true);
    final failure = await widget.onResend();
    if (!mounted) return;
    setState(() => _resending = false);

    if (failure != null) {
      _showMessage(failure.toMessage(context));
      return;
    }
    _codeController.clear();
    _startCooldown();
    _showMessage(context.language.verifyEmailResent);
  }

  @override
  Widget build(BuildContext context) {
    final language = context.language;
    final busy = _submitting || _verified;
    final canResend = !busy && !_resending && _cooldownLeft == 0;

    return AuthShell(
      title: widget.title,
      subtitle: widget.subtitle,
      form: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              language.verifyEmailCodeLabel,
              style: context.textStyle.labelMedium.copyWith(
                color: context.color.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: AppSize.spaceSm),
            OtpCodeField(
              controller: _codeController,
              enabled: !busy,
              onCompleted: (_) => _submit(),
              validator: (value) =>
                  value == null || value.trim().length != _codeLength
                  ? language.verifyEmailCodeInvalid
                  : null,
            ),
            SizedBox(height: AppSize.spaceLg),
            AppButton(
              label: language.verifyEmailSubmit,
              busy: busy,
              onPressed: _submit,
            ),
            SizedBox(height: AppSize.spaceSm),
            TextButton(
              onPressed: canResend ? _resend : null,
              style: TextButton.styleFrom(foregroundColor: context.brandAccent),
              child: Text(
                _cooldownLeft > 0
                    ? language.verifyEmailResendIn(_cooldownLeft)
                    : language.verifyEmailResend,
                style: context.textStyle.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                  color: canResend ? null : context.color.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
      footer: widget.footer,
    );
  }
}
