import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrimind_ai/features/scanner/scan_result_view.dart';
import 'package:nutrimind_ai/features/scanner/scanner_cubit.dart';
import 'package:nutrimind_ai/features/scanner/scanner_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/language/app_strings.dart';

class ScannerView extends StatelessWidget {
  const ScannerView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ScannerCubit(),
      child: const _ScannerViewBody(),
    );
  }
}

class _ScannerViewBody extends StatelessWidget {
  const _ScannerViewBody();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.tr('scan_food'))),
      body: SafeArea(
        child: BlocConsumer<ScannerCubit, ScannerState>(
          listener: (context, state) {
            if (state is ScannerSaved) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(AppStrings.tr('meal_saved'))),
              );
            }
            if (state is ScannerFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            if (state is ScannerAnalyzing || state is ScannerSaving) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is ScannerAnalyzed) {
              return ScanResultView(result: state.result);
            }

            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.restaurant_menu,
                        size: 80, color: AppColors.primaryGreen),
                    const SizedBox(height: 16),
                    Text(AppStrings.tr('scan_hint')),
                    const SizedBox(height: 32),
                    ElevatedButton.icon(
                      onPressed: () => context
                          .read<ScannerCubit>()
                          .pickAndAnalyzeImage(fromCamera: true),
                      icon: const Icon(Icons.camera_alt_outlined),
                      label: Text(AppStrings.tr('take_photo')),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () => context
                          .read<ScannerCubit>()
                          .pickAndAnalyzeImage(fromCamera: false),
                      icon: const Icon(Icons.photo_library_outlined),
                      label: Text(AppStrings.tr('choose_gallery')),
                    ),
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
