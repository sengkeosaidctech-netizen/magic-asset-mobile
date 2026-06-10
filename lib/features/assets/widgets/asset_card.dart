import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../data/models/asset.dart';
import '../asset_display.dart';

/// A single asset row on the ລາຍການ list. Shows identity, status, holder, the
/// purchase date and the asset value. Tapping opens the detail screen.
class AssetCard extends StatelessWidget {
  const AssetCard({super.key, required this.asset, required this.onTap});

  final Asset asset;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primaryXLight,
                  borderRadius: AppRadius.brMd,
                ),
                child: Icon(AssetDisplay.categoryIcon(asset),
                    size: 22, color: AppColors.primary),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(asset.name,
                              style: AppTextStyles.bodyStrong),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        StatusBadge.asset(asset.status),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text('${asset.assetCode} · ${asset.category}',
                        style: AppTextStyles.caption),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _MetaRow(
            icon: Icons.business_outlined,
            text: AssetDisplay.company(asset),
          ),
          if (AssetDisplay.hasHolder(asset))
            _MetaRow(
              icon: Icons.person_outline,
              text: '${asset.holder} · ${asset.department}',
            ),
          const Divider(height: AppSpacing.lg),
          Row(
            children: [
              const Icon(Icons.event_outlined,
                  size: 14, color: AppColors.textTertiary),
              const SizedBox(width: 4),
              Text(asset.buyDate ?? '-', style: AppTextStyles.caption),
              const Spacer(),
              Text(
                Formatters.currency(asset.price),
                style: AppTextStyles.bodyStrong
                    .copyWith(color: AppColors.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Icon(icon, size: 14, color: AppColors.textTertiary),
          const SizedBox(width: 6),
          Expanded(
            child: Text(text,
                style: AppTextStyles.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }
}
