import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:arboreal_archive/features/trees/data/models/tree_model.dart';
import 'package:arboreal_archive/features/trees/data/repositories/tree_repository.dart';

part 'tree_event.dart';
part 'tree_state.dart';

class TreeBloc extends Bloc<TreeEvent, TreeState> {
  final TreeRepository treeRepository;

  TreeBloc({required this.treeRepository}) : super(TreeInitial()) {
    on<LoadTrees>(_onLoadTrees);
    on<SearchTrees>(_onSearchTrees);
    on<FilterTreesByCategory>(_onFilterTreesByCategory);
    on<LoadTreeDetail>(_onLoadTreeDetail);
  }

  Future<void> _onLoadTrees(LoadTrees event, Emitter<TreeState> emit) async {
    emit(TreeLoading());
    try {
      final trees = await treeRepository.getTrees();
      emit(TreeLoadSuccess(trees));
    } catch (e) {
      emit(TreeLoadFailure(e.toString()));
    }
  }

  Future<void> _onSearchTrees(SearchTrees event, Emitter<TreeState> emit) async {
    emit(TreeLoading());
    try {
      final trees = await treeRepository.getTrees(search: event.searchTerm);
      emit(TreeLoadSuccess(trees));
    } catch (e) {
      emit(TreeLoadFailure(e.toString()));
    }
  }

  Future<void> _onFilterTreesByCategory(FilterTreesByCategory event, Emitter<TreeState> emit) async {
    emit(TreeLoading());
    try {
      final trees = await treeRepository.getTrees(category: event.category);
      emit(TreeLoadSuccess(trees));
    } catch (e) {
      emit(TreeLoadFailure(e.toString()));
    }
  }

  Future<void> _onLoadTreeDetail(LoadTreeDetail event, Emitter<TreeState> emit) async {
    emit(TreeDetailLoading());
    try {
      final tree = await treeRepository.getTreeById(event.treeId);
      emit(TreeDetailLoadSuccess(tree));
    } catch (e) {
      emit(TreeDetailLoadFailure(e.toString()));
    }
  }
}