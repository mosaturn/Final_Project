import 'package:equatable/equatable.dart';
import 'home_model.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeSuccess extends HomeState {
  final HomeModel data;
  const HomeSuccess(this.data);

  @override
  List<Object?> get props => [data];
}

class HomeFailure extends HomeState {
  final String message;
  const HomeFailure(this.message);

  @override
  List<Object?> get props => [message];
}
