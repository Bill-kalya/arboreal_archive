import 'package:arboreal_archive/core/services/api_service.dart';
import 'package:arboreal_archive/features/trees/data/models/tree_model.dart';
import 'package:arboreal_archive/core/constants/app_constants.dart';

class TreeRepository {
  final ApiService _apiService = ApiService();

  /// Fetches a list of tree summaries.
  /// Filters by category (excluding 'All') and search term if provided.
  Future<List<TreeSummary>> getTrees({String? category, String? search}) async {
    try {
      final data = await _apiService.get(
        AppConstants.treesEndpoint,
        queryParameters: {
          if (category != null && category.isNotEmpty && category != 'All')
            'category': category,
          if (search != null && search.isNotEmpty)
            'search': search,
        },
      );

      return (data as List)
          .map((json) => TreeSummary.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to load trees: $e');
    }
  }

  /// Fetches full tree details by ID.
  Future<Tree> getTreeById(int treeId) async {
    try {
      final data = await _apiService.get('${AppConstants.treesEndpoint}/$treeId');
      return Tree.fromJson(data);
    } catch (e) {
      throw Exception('Failed to load tree details: $e');
    }
  }

  /// Fetches tree categories.
  /// Falls back to a hardcoded list if the API fails.
  Future<List<String>> getCategories() async {
    try {
      final data = await _apiService.get(AppConstants.categoriesEndpoint);
      return (data as List).cast<String>();
    } catch (e) {
      // Fallback to default categories
      return [
        'All',
        'Medicinal',
        'Poisonous',
        'Food',
        'Sacred',
        'Rare',
        'Carnivorous',
      ];
    }
  }
}
