import 'package:equatable/equatable.dart';
import 'package:nutrimind_ai/features/scanner/scan_result_model.dart';

abstract class ScannerState extends Equatable {
  const ScannerState();

  @override
  List<Object?> get props => [];
}

class ScannerInitial extends ScannerState {
  const ScannerInitial();
}

class ScannerAnalyzing extends ScannerState {
  const ScannerAnalyzing();
}

class ScannerAnalyzed extends ScannerState {
  final ScanResultModel result;
  const ScannerAnalyzed(this.result);

  @override
  List<Object?> get props => [result];
}

class ScannerSaving extends ScannerState {
  const ScannerSaving();
}

class ScannerSaved extends ScannerState {
  const ScannerSaved();
}

class ScannerFailure extends ScannerState {
  final String message;
  const ScannerFailure(this.message);

  @override
  List<Object?> get props => [message];
}
