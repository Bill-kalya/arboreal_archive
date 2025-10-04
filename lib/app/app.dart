import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:arboreal_archive/core/themes/app_theme.dart';
import 'package:arboreal_archive/features/trees/data/repositories/tree_repository.dart';
import 'package:arboreal_archive/features/trees/presentation/blocs/tree_bloc.dart';
import './routes/app_router.dart';

class ArborealArchiveApp extends StatelessWidget {
  final AppRouter appRouter;

  const ArborealArchiveApp({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (context) => TreeRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => TreeBloc(
              treeRepository: context.read<TreeRepository>(),
            )..add(const LoadTrees()),
          ),
        ],
        child: MaterialApp.router(
          title: 'Arboreal Archive',
          theme: AppTheme.lightTheme,
          routerConfig: appRouter.router,
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}