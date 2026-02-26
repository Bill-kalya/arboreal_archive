import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:arboreal_archive/features/trees/presentation/blocs/tree_bloc.dart';
import 'package:arboreal_archive/features/trees/presentation/widgets/tree_card.dart';
import 'package:arboreal_archive/features/trees/data/models/tree_model.dart';
import 'package:arboreal_archive/features/trees/presentation/pages/tree_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  List<String> _categories = [];

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  void _loadCategories() async {
    // For now, we'll use hardcoded categories
    // Later we'll fetch from repository
    setState(() {
      _categories = [
        'All',
        'Medicinal',
        'Poisonous',
        'Food',
        'Sacred',
        'Rare',
        'Carnivorous',
      ];
    });
  }

  void _onSearch(String query) {
    if (query.isEmpty) {
      context.read<TreeBloc>().add(const LoadTrees());
    } else {
      context.read<TreeBloc>().add(SearchTrees(query));
    }
  }

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
    });

    if (category == 'All') {
      context.read<TreeBloc>().add(const LoadTrees());
    } else {
      context.read<TreeBloc>().add(FilterTreesByCategory(category));
    }
  }

  void _onTreeTap(TreeSummary tree) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => TreeDetailPage(treeId: tree.treeId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Arboreal Archive'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: ElevatedButton.icon(
              onPressed: () {
                context.go('/plants');
              },
              icon: const Icon(Icons.explore),
              label: const Text('Trefle Database'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green[700],
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search trees...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              onChanged: _onSearch,
            ),
          ),

          // Categories Filter
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: _selectedCategory == category,
                    onSelected: (selected) => _onCategorySelected(category),
                    selectedColor: Colors.green,
                    labelStyle: TextStyle(
                      color: _selectedCategory == category
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          // Trees Grid
          Expanded(
            child: BlocBuilder<TreeBloc, TreeState>(
              builder: (context, state) {
                if (state is TreeLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (state is TreeLoadFailure) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline, size: 64, color: Colors.red),
                        const SizedBox(height: 16),
                        Text(
                          'Error: ${state.error}',
                          style: const TextStyle(fontSize: 16),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            context.read<TreeBloc>().add(const LoadTrees());
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                } else if (state is TreeLoadSuccess) {
                  final trees = state.trees;

                  if (trees.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.park, size: 64, color: Colors.grey),
                          SizedBox(height: 16),
                          Text(
                            'No trees found',
                            style: TextStyle(fontSize: 18, color: Colors.grey),
                          ),
                        ],
                      ),
                    );
                  }

                  return GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.8,
                    ),
                    itemCount: trees.length,
                    itemBuilder: (context, index) {
                      final tree = trees[index];
                      return TreeCard(
                        tree: tree,
                        onTap: () => _onTreeTap(tree),
                      );
                    },
                  );
                } else {
                  // Initial state
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.park, size: 64, color: Colors.green),
                        SizedBox(height: 16),
                        Text(
                          'Welcome to Arboreal Archive',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Discover amazing trees from around the world',
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                }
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