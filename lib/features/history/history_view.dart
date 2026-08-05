import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrimind_ai/features/history/history_model.dart';
import '../../core/widgets/history_log_card.dart';
import '../../core/language/app_strings.dart';
import 'history_cubit.dart';
import 'history_state.dart';

class HistoryView extends StatelessWidget {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HistoryCubit()..loadHistory(),
      child: const _HistoryViewBody(),
    );
  }
}

class _HistoryViewBody extends StatelessWidget {
  const _HistoryViewBody();

  String _dateLabel(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final logDay = DateTime(date.year, date.month, date.day);

    if (logDay == today) return AppStrings.tr('today');
    if (logDay == today.subtract(const Duration(days: 1))) {
      return AppStrings.tr('yesterday');
    }
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.tr('history')),
      ),
      body: SafeArea(
        child: BlocBuilder<HistoryCubit, HistoryState>(
          builder: (context, state) {
            if (state is HistoryLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is HistoryFailure) {
              return Center(child: Text(state.message));
            }

            final logs = (state as HistoryLoaded).logs;

            if (logs.isEmpty) {
              return Center(
                child: Text(AppStrings.tr('no_meals_yet')),
              );
            }

            final Map<String, List<HistoryLogModel>> grouped = {};
            for (final log in logs) {
              final label = _dateLabel(log.loggedAt);
              grouped.putIfAbsent(label, () => []).add(log);
            }

            return ListView(
              padding: const EdgeInsets.all(20),
              children: grouped.entries.map((entry) {
                final dayTotal =
                    entry.value.fold<int>(0, (sum, l) => sum + l.calories);
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(entry.key,
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(fontWeight: FontWeight.bold)),
                        Text('$dayTotal ${AppStrings.tr('kcal_total')}',
                            style: Theme.of(context).textTheme.bodyMedium),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ...entry.value.map((log) => HistoryLogCard(log: log)),
                    const SizedBox(height: 20),
                  ],
                );
              }).toList(),
            );
          },
        ),
      ),
    );
  }
}
