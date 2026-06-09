import 'package:flutter/material.dart';

import '../../core/constants/app_strings.dart';
import '../../core/widgets/feature_placeholder.dart';

/// Asset register tab — scaffolded in Phase 1, implemented later.
class AssetsScreen extends StatelessWidget {
  const AssetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.tabAssets)),
      body: const FeaturePlaceholder(
        title: AppStrings.tabAssets,
        icon: Icons.inventory_2_outlined,
      ),
    );
  }
}
