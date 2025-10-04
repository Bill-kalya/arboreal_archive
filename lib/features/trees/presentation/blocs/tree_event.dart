part of 'tree_bloc.dart';

abstract class TreeEvent extends Equatable {
  const TreeEvent();

  @override
  List<Object> get props => [];
}

class LoadTrees extends TreeEvent {
  const LoadTrees();
}

class SearchTrees extends TreeEvent {
  final String searchTerm;

  const SearchTrees(this.searchTerm);

  @override
  List<Object> get props => [searchTerm];
}

class FilterTreesByCategory extends TreeEvent {
  final String category;

  const FilterTreesByCategory(this.category);

  @override
  List<Object> get props => [category];
}

class LoadTreeDetail extends TreeEvent {
  final int treeId;

  const LoadTreeDetail(this.treeId);

  @override
  List<Object> get props => [treeId];
}