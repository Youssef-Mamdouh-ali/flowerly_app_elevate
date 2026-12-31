import 'package:flutter/material.dart';

import 'config/di/di.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  configureDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flowerly App',
      theme: AppTheme.light,
      routerConfig: AppRouter.router,
    );
  }
}
