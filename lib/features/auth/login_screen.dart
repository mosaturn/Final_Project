import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrimind_ai/core/widgets/primarybotton.dart';
import 'package:nutrimind_ai/features/auth/login_cubit.dart';
import 'package:nutrimind_ai/features/auth/login_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_field.dart';
import '../../../core/widgets/add_password_field.dart';

import '../../../core/language/app_strings.dart';
import '../../../core/routes/app_routes.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthCubit(),
      child: const _LoginViewBody(),
    );
  }
}

class _LoginViewBody extends StatefulWidget {
  const _LoginViewBody();

  @override
  State<_LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<_LoginViewBody> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthCubit>().login(
          email: _emailController.text,
          password: _passwordController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthSuccess) {
              Navigator.pushReplacementNamed(context, AppRoutes.home);
            }
          },
          builder: (context, state) {
            final isLoading = state is AuthLoading;
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 60),
                    Center(
                      child: Column(
                        children: [
                          const Icon(Icons.eco_rounded,
                              color: AppColors.primaryGreen, size: 56),
                          const SizedBox(height: 8),
                          Text(
                            'NutriMind AI',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  color: AppColors.primaryGreen,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            AppStrings.tr('slogan'),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 48),
                    Text(AppStrings.tr('email'),
                        style: Theme.of(context).textTheme.labelLarge),
                    const SizedBox(height: 8),
                    AppField(
                      controller: _emailController,
                      hint: AppStrings.tr('email'),
                      validator: (v) => (v == null || !v.contains('@'))
                          ? AppStrings.tr('invalid_email')
                          : null,
                    ),
                    const SizedBox(height: 20),
                    Text(AppStrings.tr('password'),
                        style: Theme.of(context).textTheme.labelLarge),
                    const SizedBox(height: 8),
                    AddPasswordField(
                      controller: _passwordController,
                      hint: AppStrings.tr('password'),
                      validator: (v) => (v == null || v.length < 6)
                          ? AppStrings.tr('short_password')
                          : null,
                    ),
                    if (state is AuthFailure) ...[
                      const SizedBox(height: 12),
                      Text(
                        state.message,
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.error),
                      ),
                    ],
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(AppStrings.tr('forgot_password')),
                      ),
                    ),
                    const SizedBox(height: 8),
                    isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : AppButton(
                            title: AppStrings.tr('login'),
                            onPressed: () => _submit(context),
                          ),
                    const SizedBox(height: 20),
                    Center(
                      child: TextButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, AppRoutes.register),
                        child: Text(AppStrings.tr('no_account')),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
