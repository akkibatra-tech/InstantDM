import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/widgets.dart';
import '../controllers/auth_controller.dart';
import '../controllers/auth_state.dart';

class SignupView extends ConsumerStatefulWidget {
  const SignupView({super.key});

  @override
  ConsumerState<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends ConsumerState<SignupView> {
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSignUp() {
    context.go('/dashboard');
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
                AppSpacing.gap24,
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
                  'Create InstantDM Account',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                AppSpacing.gap8,
                const Text(
                  'Start automating your Instagram DMs & growing sales.',
                  style: TextStyle(fontSize: 14, color: AppColors.darkTextSecondary),
                ),
                AppSpacing.gap32,
                AppTextField(
                  controller: _fullNameController,
                  label: 'Full Name',
                  hint: 'Alex Vance',
                  prefixIcon: Icons.person_rounded,
                ),
                AppSpacing.gap16,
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
                AppSpacing.gap24,
                AppButton(
                  label: 'Create Account',
                  isLoading: isLoading,
                  onPressed: _onSignUp,
                ),
                AppSpacing.gap24,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Already have an account? '),
                    TextButton(
                      onPressed: () => context.go('/login'),
                      child: const Text('Sign In'),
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
