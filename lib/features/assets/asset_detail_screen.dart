import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/session/session_scope.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/info_row.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/status_badge.dart';
import '../../data/models/asset.dart';
import 'asset_display.dart';
import 'widgets/asset_timeline.dart';
import 'widgets/smart_actions.dart';

/// Full asset detail: summary header, basic info, status-aware smart actions
/// (role-gated) and the lifecycle timeline.
class AssetDetailScreen extends StatelessWidget {
  const AssetDetailScreen({super.key, required this.asset});

  final Asset asset;

  @override
  Widget build(BuildContext context) {
    // Only admins may operate from the Assets module; approval roles are
    // read-only here.
    final canOperate =
        SessionScope.of(context).currentUser?.role.isAdmin ?? false;

    return AppScaffold(
      title: AppStrings.assetDetailTitle,
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          _SummaryCard(asset: asset),
          const SizedBox(height: AppSpacing.xl),

          // ── B. Basic info ────────────────────────────────────────────
          const SectionHeader(title: AppStrings.sectionBasicInfo),
          const SizedBox(height: AppSpacing.md),
          AppCard(
            child: Column(
              children: [
                InfoRow(label: AppStrings.fAssetCode, value: asset.assetCode),
                InfoRow(label: AppStrings.fAssetName, value: asset.name),
                InfoRow(label: AppStrings.fCategory, value: asset.category),
                InfoRow(
                    label: AppStrings.fCompany,
                    value: AssetDisplay.company(asset)),
                InfoRow(
                    label: AppStrings.fCreatedDate, value: asset.buyDate ?? '-'),
                InfoRow(
                    label: AppStrings.fPurchasePrice,
                    value: Formatters.currency(asset.price)),
                InfoRow(
                    label: AppStrings.fResidualValue,
                    value: Formatters.currency(AssetDisplay.residualValue(asset)),
                    valueColor: AppColors.statusActive),
                InfoRow(
                    label: AppStrings.fCreatedBy,
                    value: AssetDisplay.createdBy(asset)),
                InfoRow(
                    label: AppStrings.fLastUpdated, value: asset.updated ?? '-'),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // ── C. Smart actions ─────────────────────────────────────────
          const SectionHeader(title: AppStrings.sectionSmartActions),
          const SizedBox(height: AppSpacing.md),
          SmartActions(asset: asset, canOperate: canOperate),
          const SizedBox(height: AppSpacing.xl),

          // ── D. Lifecycle timeline ────────────────────────────────────
          const SectionHeader(title: AppStrings.sectionTimeline),
          const SizedBox(height: AppSpacing.lg),
          AssetTimeline(events: buildAssetTimeline(asset)),
        ],
      ),
    );
  }
}

/// Section A — visual summary header.
class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.asset});

  final Asset asset;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 54,
                height: 54,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primaryXLight,
                  borderRadius: AppRadius.brMd,
                ),
                child: Icon(AssetDisplay.categoryIcon(asset),
                    size: 26, color: AppColors.primary),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(asset.name, style: AppTextStyles.h2),
                    const SizedBox(height: 2),
                    Text('${asset.assetCode} · ${asset.category}',
                        style: AppTextStyles.bodySmall),
                    const SizedBox(height: AppSpacing.sm),
                    StatusBadge.asset(asset.status),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: AppSpacing.xl),
          _Fact(
              icon: Icons.business_outlined,
              label: AppStrings.fCompany,
              value: AssetDisplay.company(asset)),
          _Fact(
              icon: Icons.person_outline,
              label: AppStrings.fHolder,
              value: AssetDisplay.hasHolder(asset) ? asset.holder : '-'),
          _Fact(
              icon: Icons.apartment_outlined,
              label: AppStrings.fDepartment,
              value: asset.department),
          _Fact(
              icon: Icons.place_outlined,
              label: AppStrings.fLocation,
              value: asset.location),
        ],
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.textTertiary),
          const SizedBox(width: AppSpacing.sm),
          Text(label, style: AppTextStyles.bodySmall),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(value,
                textAlign: TextAlign.right, style: AppTextStyles.bodyStrong),
          ),
        ],
      ),
    );
  }
}
