import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PrimaryListtile extends StatelessWidget {
  const PrimaryListtile({
    super.key,
    required this.title,
    required this.icon,
    this.showArrow = true,
    this.onTap,
    this.color,
    this.trailingText,
  });

  final String title;
  final IconData icon;
  final bool showArrow;
  final VoidCallback? onTap;
  final Color? color;
  final String? trailingText;

  @override
  Widget build(BuildContext context) {
    final defaultTextColor = Theme.of(context).textTheme.bodyLarge?.color;

    return ListTile(
      onTap: onTap,
      leading: Icon(
        icon,
        size: 28,
        color: color ?? AppColors.primaryGreen,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: color ?? defaultTextColor,
        ),
      ),
      trailing: trailingText != null
          ? Text(
              trailingText!,
              style: TextStyle(
                color: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.color
                    ?.withOpacity(0.7),
              ),
            )
          : (showArrow
              ? Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: color ??
                      Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.color
                          ?.withOpacity(0.7),
                )
              : const SizedBox.shrink()),
    );
  }
}
