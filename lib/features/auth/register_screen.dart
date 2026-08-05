import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrimind_ai/core/widgets/primarybotton.dart';
import 'package:nutrimind_ai/features/auth/login_cubit.dart';
import 'package:nutrimind_ai/features/auth/login_state.dart';
import '../../../core/widgets/app_field.dart';
import '../../../core/widgets/add_password_field.dart';
import '../../../core/language/app_strings.dart';
import '../../../core/routes/app_routes.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthCubit(),
      child: const _RegisterViewBody(),
    );
  }
}

class _RegisterViewBody extends StatefulWidget {
  const _RegisterViewBody();

  @override
  State<_RegisterViewBody> createState() => _RegisterViewBodyState();
}

class _RegisterViewBodyState extends State<_RegisterViewBody> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthCubit>().register(
          name: _nameController.text,
          email: _emailController.text,
          password: _passwordController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.tr('create_account'))),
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
                    const SizedBox(height: 16),
                    Text(AppStrings.tr('full_name'),
                        style: Theme.of(context).textTheme.labelLarge),
                    const SizedBox(height: 8),
                    AppField(
                      controller: _nameController,
                      hint: AppStrings.tr('full_name'),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? AppStrings.tr('enter_name')
                          : null,
                    ),
                    const SizedBox(height: 20),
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
                    const SizedBox(height: 20),
                    Text(AppStrings.tr('confirm_password'),
                        style: Theme.of(context).textTheme.labelLarge),
                    const SizedBox(height: 8),
                    AddPasswordField(
                      controller: _confirmPasswordController,
                      hint: AppStrings.tr('confirm_password'),
                      validator: (v) => (v != _passwordController.text)
                          ? AppStrings.tr('password_mismatch')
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
                    const SizedBox(height: 28),
                    isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : AppButton(
                            title: AppStrings.tr('create_account'),
                            onPressed: () => _submit(context),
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
