import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/formatters.dart';
import '../../data/mock/mock_assets.dart';
import '../../data/mock/mock_movements.dart';
import '../../data/models/asset_status.dart';

/// Home dashboard. Phase 1 shows a lightweight summary built from mock data to
/// validate theming and the data layer; full widgets land in a later phase.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final assetCount = kMockAssets.length;
    final pendingCount = kMockMovements
        .where((m) => m.status == AssetStatus.pending || m.status == AssetStatus.requested)
        .length;
    final totalValue =
        kMockAssets.fold<int>(0, (sum, a) => sum + a.price);

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.appName)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          const Text(
            'ສະບາຍດີ 👋',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'ພາບລວມຊັບສິນ',
            style: TextStyle(fontSize: 14, color: AppColors.textTertiary),
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  icon: Icons.inventory_2_outlined,
                  label: AppStrings.tabAssets,
                  value: '$assetCount',
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _StatCard(
                  icon: Icons.schedule,
                  label: 'ລໍຖ້າອະນຸມັດ',
                  value: '$pendingCount',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _StatCard(
            icon: Icons.payments_outlined,
            label: 'ມູນຄ່າລວມ',
            value: Formatters.currency(totalValue),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppColors.primary, size: 22),
            const SizedBox(height: AppSpacing.md),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: AppColors.textTertiary),
            ),
          ],
        ),
      ),
    );
  }
}
