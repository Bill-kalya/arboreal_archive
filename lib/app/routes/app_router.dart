import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:arboreal_archive/features/trees/presentation/pages/home_page.dart';
import 'package:arboreal_archive/features/trees/presentation/pages/tree_detail_page.dart';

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