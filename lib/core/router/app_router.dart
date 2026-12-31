import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app_routes.dart';

abstract final class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.login,
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const Placeholder(),
      ),
      GoRoute(
        path: AppRoutes.signUp,
        builder: (context, state) => const Placeholder(),
      ),
    ],
  );
}
