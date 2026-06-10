import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/session/app_session.dart';
import '../core/widgets/main_shell.dart';
import '../features/assets/assets_screen.dart';
import '../features/auth/login_screen.dart';
import '../features/home/home_screen.dart';
import '../features/movement/movement_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/scan/scan_screen.dart';

/// Named routes and their paths in one place to avoid stringly-typed nav.
enum AppRoute {
  login('/login'),
  home('/home'),
  assets('/assets'),
  movement('/movement'),
  profile('/profile'),
  scan('/scan');

  const AppRoute(this.path);
  final String path;
}

final _rootNavigatorKey = GlobalKey<NavigatorState>();

/// Application router.
///
/// `/login` is a standalone route. The four primary tabs live under a
/// [StatefulShellRoute] so each keeps independent navigation state, and `/scan`
/// is pushed above the shell. A [redirect] guards every screen behind the
/// in-memory [appSession]: signed-out users are bounced to `/login`, and a
/// signed-in user landing on `/login` is forwarded to `/home`.
final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: AppRoute.login.path,
  refreshListenable: appSession,
  redirect: (context, state) {
    final loggedIn = appSession.isLoggedIn;
    final atLogin = state.matchedLocation == AppRoute.login.path;
    if (!loggedIn) return atLogin ? null : AppRoute.login.path;
    if (atLogin) return AppRoute.home.path;
    return null;
  },
  routes: [
    GoRoute(
      path: AppRoute.login.path,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: AppRoute.scan.path,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const ScanScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          MainShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoute.home.path,
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoute.assets.path,
              builder: (context, state) => const AssetsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoute.movement.path,
              builder: (context, state) => const MovementScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoute.profile.path,
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
