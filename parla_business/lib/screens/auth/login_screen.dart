import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../widgets/common/parla_button.dart';
import '../../widgets/common/parla_input.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;

  Future<void> _login() async {
    setState(() => _loading = true);
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    setState(() => _loading = false);
    context.go('/dashboard');
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Text(AppStrings.appName, style: AppTextStyles.displaySmall.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700), textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text(AppStrings.login, style: AppTextStyles.headlineSmall, textAlign: TextAlign.center),
              const SizedBox(height: 32),
              ParlaInput(hintText: AppStrings.email, controller: _email, keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 16),
              ParlaInput(hintText: AppStrings.password, controller: _password, isPassword: true),
              const SizedBox(height: 24),
              ParlaButton(text: AppStrings.loginButton, isLoading: _loading, onPressed: _login),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => context.push('/register'),
                child: Text(AppStrings.register, style: TextStyle(color: AppColors.primary)),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
