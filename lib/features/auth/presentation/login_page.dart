import 'dart:async';

import 'package:ek_shathe_mobile/core/l10n/l10n_extension.dart';
import 'package:ek_shathe_mobile/core/router/app_routes.dart';
import 'package:ek_shathe_mobile/core/storage/secure_storage_service.dart';
import 'package:ek_shathe_mobile/core/theme/app_size.dart';
import 'package:ek_shathe_mobile/features/auth/data/remember_me_store.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/riverpod/auth_providers.dart';
import 'package:ek_shathe_mobile/features/auth/presentation/widgets/login_form_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_loadRememberedCredentials());
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _loadRememberedCredentials() async {
    final store = RememberMeStore(ref.read(secureStorageServiceProvider));
    final saved = await store.read();
    if (!mounted || saved == null) return;
    _emailController.text = saved.email;
    _passwordController.text = saved.password;
    setState(() => _rememberMe = true);
  }

  Future<void> _persistRememberMe({
    required String email,
    required String password,
  }) async {
    final store = RememberMeStore(ref.read(secureStorageServiceProvider));
    if (_rememberMe) {
      await store.save(email: email, password: password);
    } else {
      await store.clear();
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final messenger = ScaffoldMessenger.of(context);
    final success = await ref.read(loginControllerProvider.notifier).submit(
          email: email,
          password: password,
        );

    if (!success) {
      if (!mounted) return;
      final state = ref.read(loginControllerProvider);
      final text = state is LoginError
          ? state.failure.toMessage(context)
          : context.language.errorUnexpected;
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(text)));
      return;
    }

    await _persistRememberMe(email: email, password: password);

    if (!mounted) return;
    context.go(AppRoutePaths.home);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(loginControllerProvider);
    final isSubmitting = state is LoginSubmitting;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: AppSize.pagePadding,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: AppSize.maxContentWidth),
              child: LoginFormWidget(
                formKey: _formKey,
                emailController: _emailController,
                passwordController: _passwordController,
                rememberMe: _rememberMe,
                onRememberMeChanged: (value) {
                  setState(() => _rememberMe = value);
                },
                isSubmitting: isSubmitting,
                onSubmit: _submit,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
