import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/auth_provider.dart';
import '../../router/app_router.dart';
import '../../core/localization/localization_helper.dart';

import '../../core/error_helper.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _idController = TextEditingController(); // username or email
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = true;

  Future<void> _login() async {
    final id = _idController.text.trim();
    final password = _passwordController.text.trim();

    if (id.isEmpty || password.isEmpty) {
      _showSnack(context.l10n.enterCredentialsError);
      return;
    }

    setState(() => _isLoading = true);
    try {
      // 1. Custom Login
      final userData = await ref.read(authServiceProvider).login(
            usernameOrEmail: id,
            password: password,
          );

      // 2. Persist Session Locally
      await ref.read(currentUserProvider.notifier).saveSession(userData);

      // 3. Determine route
      final route = await getPostLoginRoute(ref, userData['id']);
      if (mounted) context.go(route);
    } catch (e) {
      if (isNetworkError(e)) {
        _showSnack(context.l10n.networkConnectionError);
      } else {
        _showSnack(context.l10n.loginFailed(e.toString().replaceAll('Exception: ', '')));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showSnack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 48),
              const Icon(Icons.agriculture_rounded,
                  size: 80, color: Color(0xFF00E676)),
              const SizedBox(height: 20),
              Text(context.l10n.welcomeBack,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center),
              const SizedBox(height: 40),
              _buildField(controller: _idController, label: context.l10n.usernameOrEmail,
                  icon: Icons.person_outline_rounded),
              const SizedBox(height: 16),
              _buildField(controller: _passwordController, label: context.l10n.password,
                  icon: Icons.lock_outline_rounded,
                  obscure: _obscurePassword,
                  toggleObscure: () =>
                      setState(() => _obscurePassword = !_obscurePassword)),
              const SizedBox(height: 32),
              _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                          color: Color(0xFF00E676)))
                  : ElevatedButton(
                      onPressed: _login,
                      child: Text(context.l10n.loginButton),
                    ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => context.push('/register'),
                child: Text(context.l10n.newUserRegister,
                    style: TextStyle(color: Color(0xFF69F0AE))),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscure = false,
    VoidCallback? toggleObscure,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.white38),
        suffixIcon: toggleObscure != null
            ? IconButton(
                icon: Icon(
                    obscure ? Icons.visibility : Icons.visibility_off,
                    color: Colors.white38),
                onPressed: toggleObscure,
              )
            : null,
      ),
    );
  }
}
