/// Example usage of the Trefle API integration
/// 
/// This file demonstrates how to use the PlantRepository to fetch plant data
/// from the Trefle API in your UI or business logic.

import 'package:arboreal_archive/features/trees/data/repositories/plant_repository.dart';
import 'package:arboreal_archive/features/trees/data/models/plant_model.dart';

class TrefleAPIExample {
  final PlantRepository _plantRepository = PlantRepository();

  /// Example 1: Search for plants by name
  Future<void> searchPlantsExample() async {
    try {
      final response = await _plantRepository.searchPlants(
        query: 'oak',
        page: 1,
      );

      print('Found ${response.data.length} plants');
      for (final plant in response.data) {
        print('- ${plant.displayName} (${plant.displayScientificName})');
        if (plant.imageUrl != null) {
          print('  Image: ${plant.imageUrl}');
        }
        if (plant.distributions.isNotEmpty) {
          print('  Distributions: ${plant.distributions.join(', ')}');
        }
      }

      print('Total pages: ${response.totalPages}');
    } catch (e) {
      print('Error: $e');
    }
  }

  /// Example 2: Get a specific plant by ID
  Future<void> getPlantByIdExample() async {
    try {
      final plant = await _plantRepository.getPlantById(123);
      
      print('Plant: ${plant.displayName}');
      print('Scientific Name: ${plant.displayScientificName}');
      print('Family: ${plant.family ?? 'Unknown'}');
      print('Status: ${plant.status ?? 'Unknown'}');
    } catch (e) {
      print('Error: $e');
    }
  }

  /// Example 3: Search by scientific name
  Future<void> searchByScientificNameExample() async {
    try {
      final response = await _plantRepository.searchByScientificName('Quercus');
      print('Found ${response.data.length} plants matching Quercus');
    } catch (e) {
      print('Error: $e');
    }
  }
}

/// Integration with BLoC pattern (recommended)
/// 
/// You can inject PlantRepository into a BLoC and emit states:
/// 
/// Example BLoC implementation:
/// 
/// class PlantBloc extends Bloc<PlantEvent, PlantState> {
///   final PlantRepository plantRepository;
///   
///   PlantBloc(this.plantRepository) : super(PlantInitial()) {
///     on<SearchPlants>((event, emit) async {
///       emit(PlantLoading());
///       try {
///         final response = await plantRepository.searchPlants(
///           query: event.query,
///           page: event.page,
///         );
///         emit(PlantLoaded(response.data));
///       } catch (e) {
///         emit(PlantError(e.toString()));
///       }
///     });
///   }
/// }
