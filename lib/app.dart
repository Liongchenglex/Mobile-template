import 'package:flutter/material.dart';

import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final router = AppRouter.router;

    return MaterialApp(
      title: 'Lingotune',
      theme: AppTheme.light,
      onGenerateRoute: router.onGenerateRoute,
      initialRoute: AppRouter.initialRoute,
    );
  }
}
