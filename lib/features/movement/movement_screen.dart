import 'package:flutter/material.dart';

import '../../core/constants/app_strings.dart';
import '../../core/widgets/feature_placeholder.dart';

/// Movement / approvals tab — scaffolded in Phase 1, implemented later.
class MovementScreen extends StatelessWidget {
  const MovementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.tabMovement)),
      body: const FeaturePlaceholder(
        title: AppStrings.tabMovement,
        icon: Icons.repeat,
      ),
    );
  }
}
