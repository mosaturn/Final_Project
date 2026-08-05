import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrimind_ai/core/widgets/state_progress_card.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/quick_action_card.dart';
import '../../core/widgets/water_amount_button.dart';
import '../../core/language/app_strings.dart';
import '../scanner/scanner_view.dart';
import '../chat/chat_view.dart';
import '../history/history_view.dart';
import 'water_cubit.dart';
import 'water_state.dart';
import 'home_cubit.dart';
import 'home_state.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit()..loadHomeData(),
      child: const _HomeViewBody(),
    );
  }
}

class _HomeViewBody extends StatelessWidget {
  const _HomeViewBody();

  void _openScanner(BuildContext context) {
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => const ScannerView()));
  }

  void _openChat(BuildContext context) {
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => const ChatView()));
  }

  void _openHistory(BuildContext context) {
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => const HistoryView()));
  }

  void _openAddWaterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return BlocProvider(
          create: (_) => WaterCubit(),
          child: BlocConsumer<WaterCubit, WaterState>(
            listener: (ctx, state) {
              if (state is WaterSaved) {
                Navigator.pop(sheetContext);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(AppStrings.tr('water_saved'))),
                );
              }
              if (state is WaterFailure) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            builder: (ctx, state) {
              final isSaving = state is WaterSaving;
              return Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(AppStrings.tr('how_much_water'),
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        WaterAmountButton(
                          label: AppStrings.tr('small_cup'),
                          onTap: isSaving
                              ? null
                              : () => ctx.read<WaterCubit>().addWater(150),
                        ),
                        WaterAmountButton(
                          label: AppStrings.tr('cup'),
                          onTap: isSaving
                              ? null
                              : () => ctx.read<WaterCubit>().addWater(250),
                        ),
                        WaterAmountButton(
                          label: AppStrings.tr('bottle'),
                          onTap: isSaving
                              ? null
                              : () => ctx.read<WaterCubit>().addWater(500),
                        ),
                      ],
                    ),
                    if (isSaving) ...[
                      const SizedBox(height: 16),
                      const CircularProgressIndicator(),
                    ],
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading || state is HomeInitial) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is HomeFailure) {
              return Center(child: Text(state.message));
            }

            final data = (state as HomeSuccess).data;

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('NutriMind AI',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppColors.primaryGreen,
                                    fontWeight: FontWeight.bold,
                                  )),
                      const CircleAvatar(radius: 20),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text('${AppStrings.tr('welcome')}, ${data.userName}!',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(AppStrings.tr('welcome_msg'),
                      style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: StatProgressCard(
                          icon: Icons.local_fire_department,
                          color: AppColors.primaryGreen,
                          label: AppStrings.tr('daily_calories'),
                          value: '${data.caloriesConsumed}/${data.dailyGoal}',
                          progress: data.progressPercent,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: StatProgressCard(
                          icon: Icons.water_drop,
                          color: Colors.blue,
                          label: AppStrings.tr('water_intake'),
                          value: '${data.waterConsumedMl}/${data.waterGoalMl}',
                          progress: data.waterProgressPercent,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.4,
                      children: [
                        QuickActionCard(
                          icon: Icons.qr_code_scanner,
                          label: AppStrings.tr('scan_food'),
                          onTap: () => _openScanner(context),
                        ),
                        QuickActionCard(
                          icon: Icons.chat_bubble_outline,
                          label: AppStrings.tr('ask_ai'),
                          onTap: () => _openChat(context),
                        ),
                        QuickActionCard(
                          icon: Icons.history,
                          label: AppStrings.tr('history'),
                          onTap: () => _openHistory(context),
                        ),
                        QuickActionCard(
                          icon: Icons.water_drop_outlined,
                          label: AppStrings.tr('add_water'),
                          onTap: () => _openAddWaterSheet(context),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
