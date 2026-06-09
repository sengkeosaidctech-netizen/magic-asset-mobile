import 'package:flutter/material.dart';

import '../../core/constants/app_strings.dart';
import '../../core/widgets/feature_placeholder.dart';

/// QR scan screen (the center action in the bottom nav). Pushed as a full
/// screen rather than living inside a tab branch. Scaffolded in Phase 1.
class ScanScreen extends StatelessWidget {
  const ScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.tabScan)),
      body: const FeaturePlaceholder(
        title: AppStrings.tabScan,
        icon: Icons.qr_code_scanner,
      ),
    );
  }
}
