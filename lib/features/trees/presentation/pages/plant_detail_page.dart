import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:arboreal_archive/features/trees/presentation/blocs/plant_bloc.dart';
import 'package:arboreal_archive/features/trees/data/models/plant_model.dart';

class PlantDetailPage extends StatefulWidget {
  final int plantId;

  const PlantDetailPage({super.key, required this.plantId});

  @override
  State<PlantDetailPage> createState() => _PlantDetailPageState();
}

class _PlantDetailPageState extends State<PlantDetailPage> {
  @override
  void initState() {
    super.initState();
    context.read<PlantBloc>().add(LoadPlantDetail(widget.plantId));
  }

  Widget _buildInfoRow(String label, String? value) {
    if (value == null || value.isEmpty) return const SizedBox();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plant Details'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.go('/plants');
          },
        ),
      ),
      body: BlocBuilder<PlantBloc, PlantState>(
        builder: (context, state) {
          if (state is PlantDetailLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (state is PlantDetailLoadFailure) {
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
                      context.read<PlantBloc>().add(LoadPlantDetail(widget.plantId));
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          } else if (state is PlantDetailLoadSuccess) {
            final plant = state.plant;
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Plant Image
                  if (plant.imageUrl != null)
                    Container(
                      width: double.infinity,
                      height: 300,
                      color: Colors.grey[300],
                      child: Image.network(
                        plant.imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.grey[300],
                          child: const Icon(Icons.image_not_supported, size: 50),
                        ),
                      ),
                    )
                  else
                    Container(
                      width: double.infinity,
                      height: 300,
                      color: Colors.grey[300],
                      child: const Icon(Icons.park, size: 100, color: Colors.green),
                    ),

                  // Plant Info
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Common Name
                        Text(
                          plant.displayName,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Scientific Name
                        Text(
                          plant.displayScientificName,
                          style: TextStyle(
                            fontSize: 16,
                            fontStyle: FontStyle.italic,
                            color: Colors.grey[700],
                          ),
                        ),

                        const SizedBox(height: 24),
                        const Divider(),
                        const SizedBox(height: 24),

                        // Details Section
                        Text(
                          'Plant Information',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 16),

                        _buildInfoRow('Family', plant.family),
                        _buildInfoRow('Genus', plant.genus),
                        _buildInfoRow('Year', plant.year),
                        _buildInfoRow('Author', plant.author),
                        _buildInfoRow('Status', plant.status),
                        if (plant.extinct != null)
                          _buildInfoRow(
                            'Extinct',
                            plant.extinct! ? 'Yes' : 'No',
                          ),

                        if (plant.distributions.isNotEmpty) ...[
                          const SizedBox(height: 24),
                          Text(
                            'Distributions',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: plant.distributions
                                .map(
                                  (distribution) => Chip(
                                    label: Text(distribution),
                                    backgroundColor: Colors.green[100],
                                  ),
                                )
                                .toList(),
                          ),
                        ],

                        if (plant.bibliography != null &&
                            plant.bibliography!.isNotEmpty) ...[
                          const SizedBox(height: 24),
                          Text(
                            'Bibliography',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              plant.bibliography!,
                              style: const TextStyle(fontSize: 13),
                            ),
                          ),
                        ],

                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          return const Center(
            child: Text('No plant data available'),
          );
        },
      ),
    );
  }
}
