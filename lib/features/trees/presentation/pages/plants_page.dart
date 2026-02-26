import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:arboreal_archive/features/trees/presentation/blocs/plant_bloc.dart';
import 'package:arboreal_archive/features/trees/presentation/widgets/plant_card.dart';
import 'package:arboreal_archive/features/trees/presentation/pages/plant_detail_page.dart';

class PlantsPage extends StatefulWidget {
  const PlantsPage({super.key});

  @override
  State<PlantsPage> createState() => _PlantsPageState();
}

class _PlantsPageState extends State<PlantsPage> {
  final TextEditingController _searchController = TextEditingController();
  int _currentPage = 1;

  @override
  void initState() {
    super.initState();
    // Load plants by default (empty search shows results)
    _performSearch('');
  }

  void _performSearch(String query) {
    _currentPage = 1;
    context.read<PlantBloc>().add(SearchPlants(query: query, page: 1));
  }

  void _nextPage(int totalPages) {
    if (_currentPage < totalPages) {
      _currentPage++;
      context.read<PlantBloc>().add(
            SearchPlants(query: _searchController.text, page: _currentPage),
          );
    }
  }

  void _previousPage() {
    if (_currentPage > 1) {
      _currentPage--;
      context.read<PlantBloc>().add(
            SearchPlants(query: _searchController.text, page: _currentPage),
          );
    }
  }

  void _onPlantTap(int plantId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => PlantDetailPage(plantId: plantId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trefle Plants Database'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.go('/');
          },
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search plants (e.g., oak, rose, tomato)...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              onSubmitted: _performSearch,
              onChanged: (value) {
                if (value.isEmpty) {
                  _performSearch('');
                }
              },
            ),
          ),

          // Plants Grid
          Expanded(
            child: BlocBuilder<PlantBloc, PlantState>(
              builder: (context, state) {
                if (state is PlantLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (state is PlantLoadFailure) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline, size: 64, color: Colors.red),
                        const SizedBox(height: 16),
                        Text(
                          'Error: ${state.error}',
                          style: const TextStyle(fontSize: 14),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            _performSearch(_searchController.text);
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                } else if (state is PlantLoadSuccess) {
                  if (state.plants.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.park, size: 64, color: Colors.grey),
                          const SizedBox(height: 16),
                          Text(
                            'No plants found for "${_searchController.text}"',
                            style: const TextStyle(fontSize: 16),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Try searching for another plant',
                            style: TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                        ],
                      ),
                    );
                  }

                  return Column(
                    children: [
                      Expanded(
                        child: GridView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.75,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                          ),
                          itemCount: state.plants.length,
                          itemBuilder: (context, index) {
                            final plant = state.plants[index];
                            return PlantCard(
                              plant: plant,
                              onTap: () => _onPlantTap(plant.id),
                            );
                          },
                        ),
                      ),
                      // Pagination Controls
                      Container(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ElevatedButton.icon(
                              onPressed: _currentPage > 1 ? _previousPage : null,
                              icon: const Icon(Icons.arrow_back),
                              label: const Text('Previous'),
                            ),
                            Text(
                              'Page ${state.currentPage} of ${state.totalPages}',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            ElevatedButton.icon(
                              onPressed: _currentPage < state.totalPages
                                  ? () => _nextPage(state.totalPages)
                                  : null,
                              icon: const Icon(Icons.arrow_forward),
                              label: const Text('Next'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }

                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.search, size: 64, color: Colors.grey),
                      const SizedBox(height: 16),
                      const Text(
                        'Search for plants to get started',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
