import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../data/mock/mock_assets.dart';
import '../../../data/models/asset.dart';
import '../../../data/models/asset_status.dart';
import 'holding_card.dart';
import 'search_field.dart';

/// The ການຖືຄອງ tab: assets currently assigned to people / departments.
///
/// Holdings are derived from the in-use assets (each has a real holder and
/// department), searchable by holder or asset.
class HoldingTab extends StatefulWidget {
  const HoldingTab({super.key, required this.onOpenAsset});

  final ValueChanged<Asset> onOpenAsset;

  @override
  State<HoldingTab> createState() => _HoldingTabState();
}

class _HoldingTabState extends State<HoldingTab> {
  String _query = '';

  static final List<Asset> _heldAssets =
      kMockAssets.where((a) => a.status == AssetStatus.inUse).toList();

  List<Asset> get _filtered {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return _heldAssets;
    return _heldAssets.where((a) {
      return a.holder.toLowerCase().contains(q) ||
          a.department.toLowerCase().contains(q) ||
          a.name.toLowerCase().contains(q) ||
          a.assetCode.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final results = _filtered;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.sm),
          child: SearchField(
            hint: AppStrings.searchHolderHint,
            onChanged: (v) => setState(() => _query = v),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Text(
            '${AppStrings.assetTabHolding}: ${results.length} ${AppStrings.listUnit}',
            style: AppTextStyles.bodySmall,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Expanded(
          child: results.isEmpty
              ? const EmptyState(
                  icon: Icons.person_search_outlined,
                  title: AppStrings.noHoldingsFound,
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg, AppSpacing.xs, AppSpacing.lg, AppSpacing.lg),
                  itemCount: results.length,
                  itemBuilder: (context, i) => HoldingCard(
                    asset: results[i],
                    onTap: () => widget.onOpenAsset(results[i]),
                  ),
                ),
        ),
      ],
    );
  }
}
