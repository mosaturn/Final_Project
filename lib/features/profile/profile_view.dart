import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrimind_ai/core/language/app_strings.dart';
import 'package:nutrimind_ai/core/language/language_notifier.dart';
import 'package:nutrimind_ai/core/theme/theme_notifier.dart';
import 'package:nutrimind_ai/core/widgets/logout_confirm.dart';
import 'package:nutrimind_ai/core/widgets/primary_listTile.dart';

import '../../core/routes/app_routes.dart';

import 'profile_cubit.dart';
import 'profile_state.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileCubit()..loadProfile(),
      child: const _ProfileViewBody(),
    );
  }
}

class _ProfileViewBody extends StatelessWidget {
  const _ProfileViewBody();

  Future<void> _editDailyGoal(BuildContext context, int currentGoal) async {
    final controller = TextEditingController(text: currentGoal.toString());

    final newGoal = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppStrings.tr('daily_goal')),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(suffixText: 'kcal'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(AppStrings.tr('cancel')),
          ),
          TextButton(
            onPressed: () {
              final value = int.tryParse(controller.text);
              Navigator.pop(ctx, value);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (newGoal != null && newGoal > 0 && context.mounted) {
      context.read<ProfileCubit>().updateDailyGoal(newGoal);
    }
  }

  Future<void> _handleLogout(BuildContext context) async {
    final confirmed = await showLogoutConfirmDialog(context);
    if (confirmed && context.mounted) {
      context.read<ProfileCubit>().logout();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.tr('profile')),
      ),
      body: SafeArea(
        child: BlocConsumer<ProfileCubit, ProfileState>(
          listener: (context, state) {
            if (state is ProfileLoggedOut) {
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.login,
                (route) => false,
              );
            }
          },
          builder: (context, state) {
            if (state is ProfileLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ProfileFailure) {
              return Center(child: Text(state.message));
            }
            if (state is! ProfileLoaded) {
              return const SizedBox.shrink();
            }

            final data = state.data;

            return ListView(
              children: [
                const SizedBox(height: 12),
                PrimaryListtile(
                  title: data.name,
                  icon: Icons.person,
                  showArrow: false,
                ),
                PrimaryListtile(
                  title: AppStrings.tr('daily_goal'),
                  icon: Icons.flag_outlined,
                  trailingText: '${data.dailyCalorieGoal} kcal',
                  showArrow: false,
                  onTap: () => _editDailyGoal(context, data.dailyCalorieGoal),
                ),
                ValueListenableBuilder<ThemeMode>(
                  valueListenable: themeNotifier,
                  builder: (context, currentMode, _) {
                    final isDark = currentMode == ThemeMode.dark;
                    return PrimaryListtile(
                      title: AppStrings.tr('theme'),
                      icon: isDark ? Icons.dark_mode : Icons.dark_mode_outlined,
                      trailingText: isDark ? 'Dark' : 'Light',
                      showArrow: false,
                      onTap: toggleTheme,
                    );
                  },
                ),
                ValueListenableBuilder<bool>(
                  valueListenable: isArabicNotifier,
                  builder: (context, isArabic, _) {
                    return PrimaryListtile(
                      title: AppStrings.tr('language'),
                      icon: Icons.language_outlined,
                      trailingText: isArabic ? 'العربية' : 'English',
                      showArrow: false,
                      onTap: toggleLanguage,
                    );
                  },
                ),
                PrimaryListtile(
                  title: AppStrings.tr('logout'),
                  icon: Icons.logout,
                  color: Colors.red,
                  showArrow: false,
                  onTap: () => _handleLogout(context),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
