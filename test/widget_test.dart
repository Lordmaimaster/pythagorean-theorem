import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pythagorean_theorem/main.dart';

void main() {
  testWidgets('Hypotenuse tab computes 3-4-5 triangle', (WidgetTester tester) async {
    await tester.pumpWidget(const PythagoreanApp());

    final fields = find.byType(TextField);
    expect(fields, findsNWidgets(2));

    await tester.enterText(fields.at(0), '3');
    await tester.enterText(fields.at(1), '4');
    await tester.pumpAndSettle();

    expect(find.text('5.00'), findsOneWidget);
  });

  testWidgets('Leg tab computes missing side and flags invalid input', (WidgetTester tester) async {
    await tester.pumpWidget(const PythagoreanApp());

    await tester.tap(find.text('Find a Side'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), '5');
    await tester.enterText(fields.at(1), '3');
    await tester.pumpAndSettle();

    expect(find.text('4.00'), findsOneWidget);

    await tester.enterText(fields.at(0), '2');
    await tester.pumpAndSettle();

    expect(find.textContaining('must be longer'), findsOneWidget);
  });
}
