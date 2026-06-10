import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_chip.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../data/mock/mock_assets.dart';
import '../../../data/models/asset.dart';
import '../asset_display.dart';
import 'asset_card.dart';
import 'search_field.dart';

/// The ລາຍການ tab: searchable, status-filtered asset list with a count summary.
class AssetListTab extends StatefulWidget {
  const AssetListTab({super.key, required this.onOpenAsset});

  final ValueChanged<Asset> onOpenAsset;

  @override
  State<AssetListTab> createState() => _AssetListTabState();
}

class _AssetListTabState extends State<AssetListTab> {
  String _query = '';
  AssetFilter _filter = AssetFilter.all;

  List<Asset> get _filtered {
    final q = _query.trim().toLowerCase();
    return kMockAssets.where((a) {
      if (!_filter.matches(a)) return false;
      if (q.isEmpty) return true;
      return a.name.toLowerCase().contains(q) ||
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
            hint: AppStrings.searchAssetHint,
            onChanged: (v) => setState(() => _query = v),
          ),
        ),
        SizedBox(
          height: 40,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            itemCount: AssetFilter.values.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
            itemBuilder: (context, i) {
              final f = AssetFilter.values[i];
              return AppChip(
                label: '${f.label} (${f.count(kMockAssets)})',
                selected: f == _filter,
                onTap: () => setState(() => _filter = f),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.sm),
          child: Text(
            '${AppStrings.filterAll}: ${results.length} ${AppStrings.listUnit}',
            style: AppTextStyles.bodySmall,
          ),
        ),
        Expanded(
          child: results.isEmpty
              ? const EmptyState(
                  icon: Icons.search_off,
                  title: AppStrings.noAssetsFound,
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg, AppSpacing.xs, AppSpacing.lg, AppSpacing.lg),
                  itemCount: results.length,
                  itemBuilder: (context, i) => AssetCard(
                    asset: results[i],
                    onTap: () => widget.onOpenAsset(results[i]),
                  ),
                ),
        ),
      ],
    );
  }
}
