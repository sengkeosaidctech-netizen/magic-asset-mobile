import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/session/session_scope.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/empty_state.dart';
import '../../data/models/user_role.dart';

/// A single movement sub-tab: a label, an icon and (later) its own screen.
class _MovementTab {
  const _MovementTab(this.label, this.icon);
  final String label;
  final IconData icon;
}

/// The movement sub-tabs available to each role. Admins manage transfers and
/// holder assignments; approver roles only see inter-company transfers and
/// transactions; the CEO has the narrowest set (no history list).
List<_MovementTab> _tabsForRole(UserRole role) {
  if (role.isAdmin) {
    return const [
      _MovementTab(AppStrings.mvTransfer, Icons.swap_horiz),
      _MovementTab(AppStrings.mvAssignReturn, Icons.assignment_return_outlined),
      _MovementTab(AppStrings.mvTransaction, Icons.receipt_long_outlined),
      _MovementTab(AppStrings.mvHistory, Icons.history),
    ];
  }
  if (role == UserRole.ceo) {
    return const [
      _MovementTab(AppStrings.mvInterCompany, Icons.business_outlined),
      _MovementTab(AppStrings.mvTransaction, Icons.receipt_long_outlined),
    ];
  }
  // Head of BU and Head of Accounting.
  return const [
    _MovementTab(AppStrings.mvInterCompany, Icons.business_outlined),
    _MovementTab(AppStrings.mvTransaction, Icons.receipt_long_outlined),
    _MovementTab(AppStrings.mvHistory, Icons.history),
  ];
}

/// Movement / approvals tab. Phase 3 only wires up role-based placeholder
/// sub-tabs; each tab's content is implemented in a later phase.
class MovementScreen extends StatelessWidget {
  const MovementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final role = SessionScope.of(context).currentUser?.role ?? UserRole.adminTech;
    final tabs = _tabsForRole(role);

    return DefaultTabController(
      length: tabs.length,
      child: AppScaffold(
        title: AppStrings.tabMovement,
        body: Column(
          children: [
            TabBar(
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.textTertiary,
              indicatorColor: AppColors.primary,
              labelStyle: AppTextStyles.label,
              unselectedLabelStyle: AppTextStyles.label,
              tabs: [
                for (final t in tabs)
                  Tab(
                    height: 44,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(t.icon, size: 16),
                        const SizedBox(width: 6),
                        Text(t.label),
                      ],
                    ),
                  ),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  for (final t in tabs)
                    EmptyState(
                      icon: t.icon,
                      title: t.label,
                      message: AppStrings.comingSoon,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
