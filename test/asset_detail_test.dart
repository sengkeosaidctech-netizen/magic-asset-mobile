// Verifies the Asset Detail screen renders for every asset status (each status
// produces a different smart-action grid) at a realistic phone size, by
// scrolling the smart-action grid — the previously-broken widget — into view.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:magic_asset_mobile/core/constants/app_strings.dart';
import 'package:magic_asset_mobile/core/session/app_session.dart';
import 'package:magic_asset_mobile/core/session/session_scope.dart';
import 'package:magic_asset_mobile/data/mock/mock_assets.dart';
import 'package:magic_asset_mobile/data/mock/mock_users.dart';
import 'package:magic_asset_mobile/data/models/asset.dart';
import 'package:magic_asset_mobile/data/models/asset_status.dart';
import 'package:magic_asset_mobile/features/assets/asset_detail_screen.dart';

Widget _wrap(Asset asset, AppSession session) {
  return SessionScope(
    session: session,
    child: MaterialApp(home: AssetDetailScreen(asset: asset)),
  );
}

Future<void> _scrollTo(WidgetTester tester, Finder target) {
  return tester.scrollUntilVisible(
    target,
    250,
    scrollable: find.byType(Scrollable).first,
  );
}

void main() {
  for (final status in AssetStatus.values) {
    final asset = kMockAssets.where((a) => a.status == status).firstOrNull;
    if (asset == null) continue;

    testWidgets('Asset detail renders & scrolls for status ${status.name}',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final session = AppSession()..login(kMockUsers.first); // admin
      await tester.pumpWidget(_wrap(asset, session));
      await tester.pumpAndSettle();

      // Summary + basic info are above the fold.
      expect(find.text(AppStrings.sectionBasicInfo), findsOneWidget);

      // Scroll the smart-action grid (the fixed widget) and timeline into view.
      await _scrollTo(tester, find.text(AppStrings.sectionSmartActions));
      await _scrollTo(tester, find.text(AppStrings.sectionTimeline));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text(AppStrings.sectionTimeline), findsOneWidget);
    });
  }

  testWidgets('Approver role sees the read-only actions notice',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final ceo = kMockUsers.firstWhere((u) => u.role.name == 'ceo');
    final session = AppSession()..login(ceo);
    final inUse = kMockAssets.firstWhere((a) => a.status == AssetStatus.inUse);

    await tester.pumpWidget(_wrap(inUse, session));
    await tester.pumpAndSettle();

    await _scrollTo(tester, find.text(AppStrings.readOnlyActions));
    expect(tester.takeException(), isNull);
    expect(find.text(AppStrings.readOnlyActions), findsOneWidget);
  });
}
