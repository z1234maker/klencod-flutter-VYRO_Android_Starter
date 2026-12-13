import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vyro/app.dart';

void main() {
  testWidgets('VYRO app starts', (WidgetTester tester) async {
    await tester.pumpWidget(const VyroApp());

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
