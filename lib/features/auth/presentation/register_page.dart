import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/widgets/auth_shell.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/widgets/register_form_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final messenger = ScaffoldMessenger.of(context);
    final email = _emailController.text.trim();
    final success = await ref
        .read(registerControllerProvider.notifier)
        .submit(
          name: _nameController.text.trim(),
          email: email,
          password: _passwordController.text,
        );

    if (!success) {
      if (!mounted) return;
      final state = ref.read(registerControllerProvider);
      final text = state is RegisterError
          ? state.failure.toMessage(context)
          : context.language.errorUnexpected;
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(text)));
      return;
    }

    if (!mounted) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(context.language.registerSuccess)));
    // Replace the sign-up form so back returns to sign in, not the form.
    context.pushReplacement(AppRoutePaths.verifyEmailPath(email));
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(registerControllerProvider);
    final isSubmitting = state is RegisterSubmitting;

    return AuthShell(
      title: context.language.registerTitle,
      subtitle: context.language.registerSubtitle,
      form: RegisterFormWidget(
        formKey: _formKey,
        nameController: _nameController,
        emailController: _emailController,
        passwordController: _passwordController,
        isSubmitting: isSubmitting,
        onSubmit: _submit,
      ),
      footer: AuthFooterLink(
        prompt: context.language.registerHaveAccountPrefix,
        action: context.language.registerHaveAccount,
        onTap: isSubmitting ? null : () => context.go(AppRoutePaths.login),
      ),
    );
  }
}
