import 'package:flutter/material.dart';

import '../core/constants/app_strings.dart';
import 'router.dart';
import 'theme.dart';

/// Root application widget. Wires the theme and the GoRouter configuration.
class MagicAssetApp extends StatelessWidget {
  const MagicAssetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: appRouter,
    );
  }
}
