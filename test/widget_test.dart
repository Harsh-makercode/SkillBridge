
import 'package:flutter_test/flutter_test.dart';
import 'package:skillbridge/app/app.dart';

void main() {
  testWidgets('SkillBridge app launches',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SkillBridgeApp());

    expect(find.text('SkillBridge'), findsOneWidget);
  });
}
