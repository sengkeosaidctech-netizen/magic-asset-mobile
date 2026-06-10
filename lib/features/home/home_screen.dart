import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/session/session_scope.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/status_badge.dart';
import '../../data/mock/mock_assets.dart';
import '../../data/mock/mock_transactions.dart';
import '../../data/models/approval_status.dart';
import '../../data/models/asset_status.dart';

/// Home dashboard. Summarises the asset register and approval pipeline from
/// mock data, built entirely from the shared widgets (AppCard, SectionHeader,
/// StatusBadge).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  int _assetsWith(Iterable<AssetStatus> statuses) =>
      kMockAssets.where((a) => statuses.contains(a.status)).length;

  int _approvalsWith(ApprovalStatus status) =>
      kMockTransactions.where((t) => t.status == status).length;

  @override
  Widget build(BuildContext context) {
    final user = SessionScope.of(context).currentUser;

    final total = kMockAssets.length;
    final inUse = _assetsWith({AssetStatus.inUse});
    final available = _assetsWith({AssetStatus.active});
    final repair = _assetsWith({AssetStatus.repair, AssetStatus.inRepair});

    final pending = _approvalsWith(ApprovalStatus.pending);
    final approved = _approvalsWith(ApprovalStatus.approved);
    final rejected = _approvalsWith(ApprovalStatus.rejected);

    return AppScaffold(
      title: AppStrings.appName,
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Text('${AppStrings.greeting} 👋', style: AppTextStyles.h1),
          const SizedBox(height: 2),
          Text(
            user == null
                ? AppStrings.dashOverview
                : '${user.name} · ${user.role.displayName}',
            style: AppTextStyles.bodySmall,
          ),
          const SizedBox(height: AppSpacing.xl),

          // ── Asset status ─────────────────────────────────────────────
          const SectionHeader(title: AppStrings.sectionAssetStatus),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: _MetricCard(
                  icon: Icons.inventory_2_outlined,
                  value: '$total',
                  label: AppStrings.statTotalAssets,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _MetricCard(
                  icon: Icons.person_outline,
                  value: '$inUse',
                  label: AppStrings.statInUse,
                  color: AppColors.statusInUse,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: _MetricCard(
                  icon: Icons.check_circle_outline,
                  value: '$available',
                  label: AppStrings.statAvailable,
                  color: AppColors.statusActive,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _MetricCard(
                  icon: Icons.build_outlined,
                  value: '$repair',
                  label: AppStrings.statRepair,
                  color: AppColors.statusRepair,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),

          // ── Approvals ────────────────────────────────────────────────
          const SectionHeader(title: AppStrings.sectionApprovals),
          const SizedBox(height: AppSpacing.md),
          AppCard(
            child: Column(
              children: [
                _ApprovalRow(
                  badge: StatusBadge.approval(ApprovalStatus.pending),
                  label: AppStrings.statPending,
                  count: pending,
                ),
                const Divider(height: AppSpacing.xl),
                _ApprovalRow(
                  badge: StatusBadge.approval(ApprovalStatus.approved),
                  label: AppStrings.statApproved,
                  count: approved,
                ),
                const Divider(height: AppSpacing.xl),
                _ApprovalRow(
                  badge: StatusBadge.approval(ApprovalStatus.rejected),
                  label: AppStrings.statRejected,
                  count: rejected,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A single asset-status metric tile.
class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: AppSpacing.md),
          Text(value, style: AppTextStyles.h1.copyWith(color: color)),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.caption),
        ],
      ),
    );
  }
}

/// A status badge + label on the left, count on the right.
class _ApprovalRow extends StatelessWidget {
  const _ApprovalRow({
    required this.badge,
    required this.label,
    required this.count,
  });

  final StatusBadge badge;
  final String label;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        badge,
        const SizedBox(width: AppSpacing.md),
        Expanded(child: Text(label, style: AppTextStyles.body)),
        Text('$count', style: AppTextStyles.h2),
      ],
    );
  }
}
