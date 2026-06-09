import 'package:flutter/material.dart';

import '../../core/constants/app_strings.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/empty_state.dart';

/// Asset register tab — scaffolded; implemented in a later phase.
class AssetsScreen extends StatelessWidget {
  const AssetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      title: AppStrings.tabAssets,
      body: EmptyState(
        title: AppStrings.tabAssets,
        message: AppStrings.comingSoon,
        icon: Icons.inventory_2_outlined,
      ),
    );
  }
}
