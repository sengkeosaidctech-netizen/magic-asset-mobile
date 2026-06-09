import 'package:flutter/material.dart';

import '../../core/constants/app_strings.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/empty_state.dart';

/// QR scan screen (the center action in the bottom nav). Pushed as a full
/// screen rather than living inside a tab branch. Scaffolded for now.
class ScanScreen extends StatelessWidget {
  const ScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      title: AppStrings.tabScan,
      body: EmptyState(
        title: AppStrings.tabScan,
        message: AppStrings.comingSoon,
        icon: Icons.qr_code_scanner,
      ),
    );
  }
}
