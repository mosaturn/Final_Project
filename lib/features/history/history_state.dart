import 'package:equatable/equatable.dart';
import 'package:nutrimind_ai/features/history/history_model.dart';

abstract class HistoryState extends Equatable {
  const HistoryState();

  @override
  List<Object?> get props => [];
}

class HistoryLoading extends HistoryState {
  const HistoryLoading();
}

class HistoryLoaded extends HistoryState {
  final List<HistoryLogModel> logs;
  const HistoryLoaded(this.logs);

  @override
  List<Object?> get props => [logs];
}

class HistoryFailure extends HistoryState {
  final String message;
  const HistoryFailure(this.message);

  @override
  List<Object?> get props => [message];
}
