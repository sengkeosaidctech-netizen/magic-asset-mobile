// Reproduction test for the "blank Assets screen" bug.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:magic_asset_mobile/app/app.dart';
import 'package:magic_asset_mobile/core/constants/app_strings.dart';
import 'package:magic_asset_mobile/features/assets/asset_detail_screen.dart';
import 'package:magic_asset_mobile/features/assets/widgets/asset_card.dart';

void main() {
  testWidgets('Real app: Assets tab shows asset cards, detail opens',
      (tester) async {
    // Tall surface so the whole login screen (and lists) build in the viewport.
    tester.view.physicalSize = const Size(1200, 2600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MagicAssetApp());
    await tester.pumpAndSettle();

    // Log in as the first role (Admin AIDC Tech).
    await tester.tap(find.text('Admin AIDC Tech'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppStrings.login));
    await tester.pumpAndSettle();

    // Go to the Assets tab.
    await tester.tap(find.text(AppStrings.tabAssets).last);
    await tester.pumpAndSettle();

    // The list tab should show asset cards.
    expect(find.byType(AssetCard), findsWidgets,
        reason: 'asset list should not be blank');

    // Open the first asset's detail.
    await tester.tap(find.byType(AssetCard).first);
    await tester.pumpAndSettle();

    expect(find.byType(AssetDetailScreen), findsOneWidget,
        reason: 'asset detail should open');
    expect(find.text(AppStrings.sectionBasicInfo), findsOneWidget,
        reason: 'asset detail should not be blank');
  });
}
