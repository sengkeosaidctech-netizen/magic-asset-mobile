import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../data/mock/mock_assets.dart';
import '../../data/mock/mock_movements.dart';
import '../../data/models/approval_status.dart';
import '../../data/mock/mock_transactions.dart';

/// Home dashboard. Shows a lightweight summary built from mock data to validate
/// theming and the data layer; full widgets land in a later phase.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final assetCount = kMockAssets.length;
    final pendingTx = kMockTransactions
        .where((t) => t.status == ApprovalStatus.pending)
        .length;
    final pendingMoves = kMockMovements.length;
    final totalValue = kMockAssets.fold<int>(0, (sum, a) => sum + a.price);

    return AppScaffold(
      title: AppStrings.appName,
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Text('ສະບາຍດີ 👋', style: AppTextStyles.h1),
          const SizedBox(height: 2),
          Text('ພາບລວມຊັບສິນ', style: AppTextStyles.bodySmall),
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
                  value: '${pendingTx + pendingMoves}',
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
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 22),
          const SizedBox(height: AppSpacing.md),
          Text(value, style: AppTextStyles.h2),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.caption),
        ],
      ),
    );
  }
}
