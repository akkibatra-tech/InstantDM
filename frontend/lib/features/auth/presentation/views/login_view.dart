import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/widgets.dart';
import '../controllers/auth_controller.dart';
import '../controllers/auth_state.dart';

class LoginView extends ConsumerStatefulWidget {
  const LoginView({super.key});

  @override
  ConsumerState<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends ConsumerState<LoginView> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLogin() {
    ref.read(authControllerProvider.notifier).login(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );
  }

  void _onGoogleSSO() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Google Single Sign-On initializing...')),
    );
  }

  void _onAppleSSO() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Apple Single Sign-On initializing...')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final isLoading = authState.status == AuthStatus.loading;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.p24,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.asset(
                      'assets/images/logo.png',
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Icon(Icons.bolt_rounded, size: 44, color: Colors.white),
                      ),
                    ),
                  ),
                ),
                AppSpacing.gap24,
                const Text(
                  'Welcome Back to InstantDM',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                AppSpacing.gap8,
                const Text(
                  'Automate your Instagram DMs & scale your leads.',
                  style: TextStyle(fontSize: 14, color: AppColors.darkTextSecondary),
                ),
                AppSpacing.gap32,
                AppTextField(
                  controller: _emailController,
                  label: 'Email Address',
                  hint: 'alex@acme.com',
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icons.email_rounded,
                ),
                AppSpacing.gap16,
                AppTextField(
                  controller: _passwordController,
                  label: 'Password',
                  hint: '••••••••',
                  obscureText: true,
                  prefixIcon: Icons.lock_rounded,
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Password reset instructions sent to your email.')),
                      );
                    },
                    child: const Text('Forgot Password?'),
                  ),
                ),
                AppSpacing.gap16,
                AppButton(
                  label: 'Sign In',
                  isLoading: isLoading,
                  onPressed: _onLogin,
                ),
                AppSpacing.gap24,
                const Row(
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text('OR CONTINUE WITH', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),
                AppSpacing.gap24,
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _onGoogleSSO,
                        icon: const Icon(Icons.g_mobiledata_rounded, size: 28),
                        label: const Text('Google'),
                        style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
                      ),
                    ),
                    AppSpacing.gap16,
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _onAppleSSO,
                        icon: const Icon(Icons.apple_rounded, size: 24),
                        label: const Text('Apple'),
                        style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
                      ),
                    ),
                  ],
                ),
                AppSpacing.gap24,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Don\'t have an account? '),
                    TextButton(
                      onPressed: () => context.go('/register'),
                      child: const Text('Sign Up'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
