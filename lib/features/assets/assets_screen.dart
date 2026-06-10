import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../data/models/asset.dart';
import 'widgets/asset_list_tab.dart';
import 'widgets/holding_tab.dart';

/// Assets module entry. Hosts the two tabs — ລາຍການ (asset list) and
/// ການຖືຄອງ (current holdings) — both of which open the asset detail screen.
class AssetsScreen extends StatelessWidget {
  const AssetsScreen({super.key});

  void _openAsset(BuildContext context, Asset asset) {
    context.push(assetDetailLocation(asset.assetCode), extra: asset);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: AppScaffold(
        title: AppStrings.tabAssets,
        body: Column(
          children: [
            TabBar(
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.textTertiary,
              indicatorColor: AppColors.primary,
              labelStyle: AppTextStyles.bodyStrong,
              unselectedLabelStyle: AppTextStyles.bodyStrong,
              tabs: const [
                Tab(text: AppStrings.assetTabList),
                Tab(text: AppStrings.assetTabHolding),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  AssetListTab(onOpenAsset: (a) => _openAsset(context, a)),
                  HoldingTab(onOpenAsset: (a) => _openAsset(context, a)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
