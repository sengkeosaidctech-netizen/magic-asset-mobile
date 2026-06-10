import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../data/models/asset.dart';
import '../asset_display.dart';

/// A holding row on the ການຖືຄອງ tab: who holds which asset, in which
/// department, since when. Tapping opens the asset detail screen.
class HoldingCard extends StatelessWidget {
  const HoldingCard({super.key, required this.asset, required this.onTap});

  final Asset asset;
  final VoidCallback onTap;

  String get _initial {
    final trimmed = asset.holder.replaceAll('.', '').trim();
    return trimmed.isEmpty ? '?' : trimmed.characters.first;
  }

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.primaryXLight,
                child: Text(_initial,
                    style: AppTextStyles.title
                        .copyWith(color: AppColors.primary)),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(asset.holder, style: AppTextStyles.bodyStrong),
                    const SizedBox(height: 1),
                    Text(asset.department, style: AppTextStyles.caption),
                  ],
                ),
              ),
              StatusBadge.asset(asset.status),
            ],
          ),
          const Divider(height: AppSpacing.lg),
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.surfaceAlt,
                  borderRadius: AppRadius.brSm,
                ),
                child: Icon(AssetDisplay.categoryIcon(asset),
                    size: 18, color: AppColors.primary),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(asset.name,
                        style: AppTextStyles.body,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                    Text(
                      '${asset.assetCode} · ${AssetDisplay.company(asset)}',
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              const Icon(Icons.event_outlined,
                  size: 14, color: AppColors.textTertiary),
              const SizedBox(width: 4),
              Text(
                '${AppStrings.fAssignedDate}: ${AssetDisplay.assignedDate(asset)}',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
