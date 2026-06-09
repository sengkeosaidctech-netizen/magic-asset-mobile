import 'package:flutter/material.dart';

import '../../core/constants/app_strings.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/empty_state.dart';

/// Movement / approvals tab — scaffolded; implemented in a later phase.
class MovementScreen extends StatelessWidget {
  const MovementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      title: AppStrings.tabMovement,
      body: EmptyState(
        title: AppStrings.tabMovement,
        message: AppStrings.comingSoon,
        icon: Icons.repeat,
      ),
    );
  }
}
