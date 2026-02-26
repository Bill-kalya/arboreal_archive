import 'package:arboreal_archive/core/services/api_service.dart';
import 'package:arboreal_archive/features/trees/data/models/plant_model.dart';
import 'package:arboreal_archive/core/constants/app_constants.dart';

class PlantRepository {
  final ApiService _apiService = ApiService();

  /// Fetches plants from Trefle API
  /// [query] - Search term for plant name
  /// [page] - Page number for pagination (default: 1)
  Future<PlantResponse> searchPlants({
    String? query,
    int page = 1,
  }) async {
    try {
      final queryParams = {
        'token': AppConstants.trefleApiToken,
        'page': page,
      };

      if (query != null && query.isNotEmpty) {
        queryParams['q'] = query;
      }

      final data = await _apiService.getAbsolute(
        AppConstants.trefleApiEndpoint,
        queryParameters: queryParams,
      );

      return PlantResponse.fromJson(data);
    } catch (e) {
      throw Exception('Failed to search plants: $e');
    }
  }

  /// Fetches a single plant by ID from Trefle API
  Future<Plant> getPlantById(int plantId) async {
    try {
      final data = await _apiService.getAbsolute(
        '${AppConstants.trefleApiEndpoint}/$plantId',
        queryParameters: {
          'token': AppConstants.trefleApiToken,
        },
      );

      return Plant.fromJson(data['data'] ?? data);
    } catch (e) {
      throw Exception('Failed to load plant details: $e');
    }
  }

  /// Fetches plants by common name
  Future<PlantResponse> searchByCommonName(String commonName, {int page = 1}) async {
    return searchPlants(query: commonName, page: page);
  }

  /// Fetches plants by scientific name
  Future<PlantResponse> searchByScientificName(String scientificName, {int page = 1}) async {
    return searchPlants(query: scientificName, page: page);
  }
}
