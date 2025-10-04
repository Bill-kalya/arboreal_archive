import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:arboreal_archive/features/trees/presentation/blocs/tree_bloc.dart';
import 'package:arboreal_archive/features/trees/data/models/tree_model.dart';

class TreeDetailPage extends StatefulWidget {
  final int treeId;

  const TreeDetailPage({super.key, required this.treeId});

  @override
  State<TreeDetailPage> createState() => _TreeDetailPageState();
}

class _TreeDetailPageState extends State<TreeDetailPage> {
  @override
  void initState() {
    super.initState();
    // Load tree details when page opens
    context.read<TreeBloc>().add(LoadTreeDetail(widget.treeId));
  }

  Widget _buildInfoRow(String label, String? value) {
    if (value == null || value.isEmpty) return const SizedBox();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChips(List<String> categories) {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: categories.map((category) => Chip(
        label: Text(category),
        backgroundColor: _getCategoryColor(category),
        labelStyle: const TextStyle(color: Colors.white),
      )).toList(),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'medicinal':
        return Colors.blue;
      case 'poisonous':
        return Colors.red;
      case 'food':
        return Colors.orange;
      case 'sacred':
        return Colors.purple;
      case 'rare':
        return Colors.amber;
      case 'carnivorous':
        return Colors.teal;
      default:
        return Colors.green;
    }
  }

  IconData _getFactIcon(String factType) {
    switch (factType.toUpperCase()) {
      case 'MEDICINAL':
        return Icons.medical_services;
      case 'CULTURAL':
        return Icons.celebration;
      case 'TOXICITY':
        return Icons.warning;
      case 'HISTORICAL':
        return Icons.history;
      case 'FOOD':
        return Icons.restaurant;
      default:
        return Icons.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tree Details'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: BlocBuilder<TreeBloc, TreeState>(
        builder: (context, state) {
          if (state is TreeDetailLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (state is TreeDetailLoadFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text('Error: ${state.error}'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<TreeBloc>().add(LoadTreeDetail(widget.treeId));
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          } else if (state is TreeDetailLoadSuccess) {
            final tree = state.tree;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Center(
                    child: Column(
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.park,
                            size: 60,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          tree.commonName,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          tree.scientificName,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade600,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Categories
                  _buildCategoryChips(tree.categories),

                  const SizedBox(height: 24),

                  // Description
                  if (tree.description != null && tree.description!.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Description',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          tree.description!,
                          style: const TextStyle(fontSize: 16, height: 1.5),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),

                  // Quick Facts
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Quick Facts',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildInfoRow('Family', tree.family),
                          _buildInfoRow('Lifespan', tree.lifespanText),
                          _buildInfoRow('Growth Time', tree.growthTimeText),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Growth Conditions
                  if (tree.growthConditions != null)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Growth Conditions',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            _buildInfoRow('Sunlight', tree.growthConditions!.sunlight),
                            _buildInfoRow('Soil Type', tree.growthConditions!.soilType),
                            _buildInfoRow('Hardiness Zone', tree.growthConditions!.hardinessZone),
                            _buildInfoRow('Water Needs', tree.growthConditions!.waterRequirements),
                            _buildInfoRow('Climate', tree.growthConditions!.climate),
                          ],
                        ),
                      ),
                    ),

                  const SizedBox(height: 16),

                  // Facts & Uses
                  if (tree.facts.isNotEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Facts & Uses',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ...tree.facts.map((fact) => ListTile(
                              leading: Icon(_getFactIcon(fact.factType)),
                              title: Text(
                                fact.factType.replaceAll('_', ' '),
                                style: const TextStyle(fontWeight: FontWeight.w600),
                              ),
                              subtitle: Text(fact.factDescription),
                              contentPadding: EdgeInsets.zero,
                            )).toList(),
                          ],
                        ),
                      ),
                    ),

                  const SizedBox(height: 16),

                  // Distribution
                  if (tree.distribution.isNotEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Distribution',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ...tree.distribution.map((location) => ListTile(
                              leading: const Icon(Icons.location_on),
                              title: Text(location.regionName),
                              subtitle: location.country != null
                                  ? Text(location.country!)
                                  : null,
                              trailing: location.abundance != null
                                  ? Chip(
                                label: Text(location.abundance!),
                                backgroundColor: Colors.green.shade100,
                              )
                                  : null,
                              contentPadding: EdgeInsets.zero,
                            )).toList(),
                          ],
                        ),
                      ),
                    ),

                  const SizedBox(height: 32),
                ],
              ),
            );
          } else {
            return const Center(
              child: Text('Unexpected state'),
            );
          }
        },
      ),
    );
  }
}