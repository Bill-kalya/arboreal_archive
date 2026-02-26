import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:arboreal_archive/features/trees/data/models/plant_model.dart';
import 'package:arboreal_archive/features/trees/data/repositories/plant_repository.dart';

part 'plant_event.dart';
part 'plant_state.dart';

class PlantBloc extends Bloc<PlantEvent, PlantState> {
  final PlantRepository plantRepository;

  PlantBloc({required this.plantRepository}) : super(PlantInitial()) {
    on<SearchPlants>(_onSearchPlants);
    on<LoadPlantDetail>(_onLoadPlantDetail);
  }

  Future<void> _onSearchPlants(SearchPlants event, Emitter<PlantState> emit) async {
    emit(PlantLoading());
    try {
      final response = await plantRepository.searchPlants(
        query: event.query,
        page: event.page,
      );
      emit(PlantLoadSuccess(
        plants: response.data,
        currentPage: response.currentPage ?? 1,
        totalPages: response.totalPages ?? 1,
      ));
    } catch (e) {
      emit(PlantLoadFailure(e.toString()));
    }
  }

  Future<void> _onLoadPlantDetail(LoadPlantDetail event, Emitter<PlantState> emit) async {
    emit(PlantDetailLoading());
    try {
      final plant = await plantRepository.getPlantById(event.plantId);
      emit(PlantDetailLoadSuccess(plant));
    } catch (e) {
      emit(PlantDetailLoadFailure(e.toString()));
    }
  }
}
