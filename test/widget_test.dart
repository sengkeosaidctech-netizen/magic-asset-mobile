// Basic smoke test for the MAGIC ASSET app.

import 'package:flutter_test/flutter_test.dart';

import 'package:magic_asset_mobile/app/app.dart';

void main() {
  testWidgets('App boots to the login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MagicAssetApp());
    await tester.pumpAndSettle();

    // The login screen shows the brand name and a login action.
    expect(find.text('MAGIC ASSET'), findsOneWidget);
    expect(find.text('ເຂົ້າສູ່ລະບົບ'), findsOneWidget);
  });
}
