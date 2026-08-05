import 'dart:convert';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../../features/history/history_model.dart';

class HistoryLogCard extends StatelessWidget {
  final HistoryLogModel log;
  const HistoryLogCard({super.key, required this.log});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: log.imageBase64.isNotEmpty
                ? Image.memory(
                    base64Decode(log.imageBase64),
                    width: 64,
                    height: 64,
                    fit: BoxFit.cover,
                  )
                : Container(
                    width: 64,
                    height: 64,
                    color: AppColors.backgroundLight,
                    child: const Icon(Icons.restaurant,
                        color: AppColors.primaryGreen),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(log.foodName,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(
                  '${log.loggedAt.hour.toString().padLeft(2, '0')}:${log.loggedAt.minute.toString().padLeft(2, '0')}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Text(
            '${log.calories} kcal',
            style: const TextStyle(
                color: AppColors.primaryGreen, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
