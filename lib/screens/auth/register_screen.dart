import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/auth_provider.dart';
import '../../providers/farmer_profile_provider.dart';
import '../../core/localization/localization_helper.dart';

import '../../core/error_helper.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  Future<void> _register() async {
    final name = _nameController.text.trim();
    final username = _usernameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final confirm = _confirmPasswordController.text.trim();

    if (name.isEmpty || username.isEmpty || email.isEmpty || password.isEmpty || confirm.isEmpty) {
      _showSnack(context.l10n.fillAllFieldsError);
      return;
    }
    if (password != confirm) {
      _showSnack(context.l10n.passwordsDoNotMatchError);
      return;
    }
    if (password.length < 6) {
      _showSnack(context.l10n.passwordTooShortError);
      return;
    }

    setState(() => _isLoading = true);
    try {
      // 1. Custom Register
      final userData = await ref.read(authServiceProvider).register(
            fullName: name,
            username: username,
            email: email,
            password: password,
          );

      // 2. Persist Session Locally
      await ref.read(currentUserProvider.notifier).saveSession(userData);

      // 3. Load Profile into state
      await ref.read(farmerProfileProvider.notifier).loadProfile(userData['id']);

      // 4. Navigate to onboarding
      if (mounted) context.go('/onboarding');
    } catch (e) {
      if (isNetworkError(e)) {
        _showSnack(context.l10n.networkConnectionError);
      } else {
        _showSnack(context.l10n.registrationFailed(e.toString().replaceAll('Exception: ', '')));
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
              const SizedBox(height: 32),
              const Icon(Icons.agriculture_rounded,
                  size: 72, color: Color(0xFF00E676)),
              const SizedBox(height: 16),
              Text(context.l10n.createAccount,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center),
              const SizedBox(height: 36),
              _buildField(controller: _nameController, label: context.l10n.fullName,
                  icon: Icons.person_outline_rounded),
              const SizedBox(height: 16),
              _buildField(controller: _usernameController, label: context.l10n.username,
                  icon: Icons.alternate_email_rounded),
              const SizedBox(height: 16),
              _buildField(controller: _emailController, label: context.l10n.emailAddress,
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 16),
              _buildField(controller: _passwordController, label: context.l10n.password,
                  icon: Icons.lock_outline_rounded,
                  obscure: _obscurePassword,
                  toggleObscure: () =>
                      setState(() => _obscurePassword = !_obscurePassword)),
              const SizedBox(height: 16),
              _buildField(controller: _confirmPasswordController,
                  label: context.l10n.confirmPassword,
                  icon: Icons.lock_outline_rounded,
                  obscure: _obscureConfirm,
                  toggleObscure: () =>
                      setState(() => _obscureConfirm = !_obscureConfirm)),
              const SizedBox(height: 32),
              _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                          color: Color(0xFF00E676)))
                  : ElevatedButton(
                      onPressed: _register,
                      child: Text(context.l10n.createAccount),
                    ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => context.pop(),
                child: Text(context.l10n.alreadyHaveAccountLogin,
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
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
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
