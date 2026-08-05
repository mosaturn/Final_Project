import 'package:flutter/material.dart';
import 'package:nutrimind_ai/core/theme/AppTextStyles.dart';
import '../theme/app_theme.dart';

class AppButton extends StatelessWidget {
  const AppButton({super.key, required this.title, this.onPressed});
  final String title;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        fixedSize: const Size.fromHeight(56),
        backgroundColor: AppColors.primaryGreen,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      child: Text(title, style: AppTextStyles.buttonText),
    );
  }
}
