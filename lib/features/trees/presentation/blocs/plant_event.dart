part of 'plant_bloc.dart';

abstract class PlantEvent extends Equatable {
  const PlantEvent();

  @override
  List<Object> get props => [];
}

class SearchPlants extends PlantEvent {
  final String query;
  final int page;

  const SearchPlants({required this.query, this.page = 1});

  @override
  List<Object> get props => [query, page];
}

class LoadPlantDetail extends PlantEvent {
  final int plantId;

  const LoadPlantDetail(this.plantId);

  @override
  List<Object> get props => [plantId];
}
