import 'package:equatable/equatable.dart';

abstract class WaterState extends Equatable {
  const WaterState();

  @override
  List<Object?> get props => [];
}

class WaterInitial extends WaterState {
  const WaterInitial();
}

class WaterSaving extends WaterState {
  const WaterSaving();
}

class WaterSaved extends WaterState {
  const WaterSaved();
}

class WaterFailure extends WaterState {
  final String message;
  const WaterFailure(this.message);

  @override
  List<Object?> get props => [message];
}
