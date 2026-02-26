import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:arboreal_archive/features/trees/presentation/pages/home_page.dart';
import 'package:arboreal_archive/features/trees/presentation/pages/tree_detail_page.dart';
import 'package:arboreal_archive/features/trees/presentation/pages/plants_page.dart';
import 'package:arboreal_archive/features/trees/presentation/pages/plant_detail_page.dart';

class AppRouter {
  late final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        pageBuilder: (context, state) {
          return MaterialPage(
            key: state.pageKey,
            child: const HomePage(),
          );
        },
        routes: [
          GoRoute(
            path: 'tree/:treeId',
            name: 'tree_detail',
            pageBuilder: (context, state) {
              final treeId = int.parse(state.pathParameters['treeId']!);
              return MaterialPage(
                key: state.pageKey,
                child: TreeDetailPage(treeId: treeId),
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: '/plants',
        name: 'plants',
        pageBuilder: (context, state) {
          return MaterialPage(
            key: state.pageKey,
            child: const PlantsPage(),
          );
        },
        routes: [
          GoRoute(
            path: 'plant/:plantId',
            name: 'plant_detail',
            pageBuilder: (context, state) {
              final plantId = int.parse(state.pathParameters['plantId']!);
              return MaterialPage(
                key: state.pageKey,
                child: PlantDetailPage(plantId: plantId),
              );
            },
          ),
        ],
      ),
    ],
    errorPageBuilder: (context, state) {
      return MaterialPage(
        key: state.pageKey,
        child: Scaffold(
          body: Center(
            child: Text('Error: ${state.error}'),
          ),
        ),
      );
    },
  );
}