part of 'tree_bloc.dart';

abstract class TreeState extends Equatable {
  const TreeState();

  @override
  List<Object> get props => [];
}

class TreeInitial extends TreeState {}

class TreeLoading extends TreeState {}

class TreeLoadSuccess extends TreeState {
  final List<TreeSummary> trees;

  const TreeLoadSuccess(this.trees);

  @override
  List<Object> get props => [trees];
}

class TreeLoadFailure extends TreeState {
  final String error;

  const TreeLoadFailure(this.error);

  @override
  List<Object> get props => [error];
}

class TreeDetailLoading extends TreeState {}

class TreeDetailLoadSuccess extends TreeState {
  final Tree tree;

  const TreeDetailLoadSuccess(this.tree);

  @override
  List<Object> get props => [tree];
}

class TreeDetailLoadFailure extends TreeState {
  final String error;

  const TreeDetailLoadFailure(this.error);

  @override
  List<Object> get props => [error];
}