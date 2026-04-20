part of 'shoes_cubit.dart';

abstract class ShoesState {}

class ShoesInitial extends ShoesState {}

class ShoesLoading extends ShoesState {}

class ShoesLoaded extends ShoesState {
  final List<ShoesModel> shoes;

  ShoesLoaded(this.shoes);
}

class ShoesError extends ShoesState {
  final String message;

  ShoesError(this.message);
}