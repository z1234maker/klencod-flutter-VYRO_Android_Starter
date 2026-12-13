import 'package:flutter_test/flutter_test.dart';
import 'package:vyro/app.dart';

void main() {
  testWidgets('VYRO app starts', (WidgetTester tester) async {
    await tester.pumpWidget(const VyroApp());

    expect(find.text('VYRO'), findsOneWidget);
  });
}
