import 'package:flutter_test/flutter_test.dart';

import 'package:mechoncall/app/app.dart';

void main() {
  testWidgets('App renders', (WidgetTester tester) async {
    await tester.pumpWidget(const MechoncallApp());
    expect(find.byType(MechoncallApp), findsOneWidget);
  });
}
