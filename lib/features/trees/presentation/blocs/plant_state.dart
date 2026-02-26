part of 'plant_bloc.dart';

abstract class PlantState extends Equatable {
  const PlantState();

  @override
  List<Object> get props => [];
}

class PlantInitial extends PlantState {}

class PlantLoading extends PlantState {}

class PlantLoadSuccess extends PlantState {
  final List<Plant> plants;
  final int currentPage;
  final int totalPages;

  const PlantLoadSuccess({
    required this.plants,
    required this.currentPage,
    required this.totalPages,
  });

  @override
  List<Object> get props => [plants, currentPage, totalPages];
}

class PlantLoadFailure extends PlantState {
  final String error;

  const PlantLoadFailure(this.error);

  @override
  List<Object> get props => [error];
}

class PlantDetailLoading extends PlantState {}

class PlantDetailLoadSuccess extends PlantState {
  final Plant plant;

  const PlantDetailLoadSuccess(this.plant);

  @override
  List<Object> get props => [plant];
}

class PlantDetailLoadFailure extends PlantState {
  final String error;

  const PlantDetailLoadFailure(this.error);

  @override
  List<Object> get props => [error];
}
