import 'package:flutter/material.dart';

import '../core/constants/app_strings.dart';
import '../core/session/app_session.dart';
import '../core/session/session_scope.dart';
import 'router.dart';
import 'theme.dart';

/// Root application widget. Wires the theme, the GoRouter configuration and the
/// in-memory [AppSession] (exposed to the whole tree via [SessionScope]).
class MagicAssetApp extends StatelessWidget {
  const MagicAssetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: appRouter,
      // SessionScope sits above the routed screens so any screen can read and
      // react to the active user.
      builder: (context, child) =>
          SessionScope(session: appSession, child: child!),
    );
  }
}
