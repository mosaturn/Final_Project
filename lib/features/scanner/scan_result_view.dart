import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrimind_ai/core/theme/app_theme.dart';
import 'package:nutrimind_ai/core/widgets/macro_row.dart';
import 'package:nutrimind_ai/core/language/app_strings.dart';
import '../../features/scanner/scanner_cubit.dart';

class ScanResultView extends StatelessWidget {
  final dynamic result; // ScanResultModel
  const ScanResultView({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.memory(
              base64Decode(result.imageBase64),
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(result.foodName,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold)),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primaryGreen,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text('${result.calories} KCAL',
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          MacroRow(label: AppStrings.tr('protein'), value: result.protein),
          MacroRow(label: AppStrings.tr('carbs'), value: result.carbs),
          MacroRow(label: AppStrings.tr('fats'), value: result.fats),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).cardTheme.color,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Row(
              children: [
                const Icon(Icons.eco, color: AppColors.primaryGreen),
                const SizedBox(width: 10),
                Expanded(child: Text(result.aiInsight)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => context.read<ScannerCubit>().saveMeal(result),
            child: Text(AppStrings.tr('add_to_log')),
          ),
        ],
      ),
    );
  }
}
