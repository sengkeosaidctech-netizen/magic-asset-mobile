// Basic smoke test for the MAGIC ASSET app.

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:magic_asset_mobile/app/app.dart';

void main() {
  testWidgets('App boots to the login screen', (WidgetTester tester) async {
    // Tall surface so the whole (scrollable) login screen builds in the
    // viewport, including the login button below the role list.
    tester.view.physicalSize = const Size(1200, 2600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MagicAssetApp());
    await tester.pumpAndSettle();

    // The login screen shows the brand name and a login action.
    expect(find.text('MAGIC ASSET'), findsOneWidget);
    expect(find.text('ເຂົ້າສູ່ລະບົບ'), findsOneWidget);
  });
}
