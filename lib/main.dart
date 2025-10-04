import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'app/app.dart';
import 'app/routes/app_router.dart';
import './features/trees/data/repositories/tree_repository.dart';
import './features/trees/presentation/blocs/tree_bloc.dart';

void main() {
  runApp(ArborealArchiveApp(appRouter: AppRouter()));
}