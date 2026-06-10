import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../constants/app_colors.dart';
import '../constants/app_shadows.dart';
import '../constants/app_strings.dart';
import '../session/session_scope.dart';

/// App shell hosting the four primary tabs plus the center "scan" action.
///
/// Wraps a [StatefulNavigationShell] (from GoRouter's `StatefulShellRoute`) so
/// each tab keeps its own navigation state. The center scan button is not a
/// branch — it pushes the scan screen on top of the current tab. Scanning is an
/// operational action, so the button only appears for roles that operate assets
/// (admins and accounting); approval-only roles (Head of BU, CEO) don't see it.
class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _goBranch(int index) {
    navigationShell.goBranch(
      index,
      // Tapping the active tab again returns it to its initial route.
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final role = SessionScope.of(context).currentUser?.role;
    final showScan = role?.canOperate ?? false;

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: _BottomNav(
        currentIndex: navigationShell.currentIndex,
        onTap: _goBranch,
        showScan: showScan,
        onScan: () => context.push(AppRoute.scan.path),
      ),
    );
  }
}

class _NavItem {
  const _NavItem(this.icon, this.label);
  final IconData icon;
  final String label;
}

const _navItems = <_NavItem>[
  _NavItem(Icons.home_outlined, AppStrings.tabHome),
  _NavItem(Icons.inventory_2_outlined, AppStrings.tabAssets),
  _NavItem(Icons.repeat, AppStrings.tabMovement),
  _NavItem(Icons.person_outline, AppStrings.tabProfile),
];

class _BottomNav extends StatelessWidget {
  const _BottomNav({
    required this.currentIndex,
    required this.onTap,
    required this.onScan,
    required this.showScan,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onScan;

  /// Whether to show the center scan action (operational roles only).
  final bool showScan;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
        boxShadow: AppShadows.nav,
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              _tab(0),
              _tab(1),
              if (showScan) _scanButton(),
              _tab(2),
              _tab(3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tab(int index) {
    final item = _navItems[index];
    final selected = index == currentIndex;
    final color = selected ? AppColors.primary : AppColors.textTertiary;
    return Expanded(
      child: InkWell(
        onTap: () => onTap(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(item.icon, size: 22, color: color),
            const SizedBox(height: 3),
            Text(
              item.label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _scanButton() {
    return Expanded(
      child: Center(
        child: GestureDetector(
          onTap: onScan,
          child: Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
              boxShadow: AppShadows.fab,
            ),
            child: const Icon(Icons.qr_code_scanner, color: Colors.white, size: 24),
          ),
        ),
      ),
    );
  }
}
