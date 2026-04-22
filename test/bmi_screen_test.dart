import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../lib/bmi_screen.dart';

void main() {
  group('Alternate BMI solution tests', () {
    test('deriveBmiValue computes expected BMI', () {
      final double value = deriveBmiValue(
        stature: const HeightSelection(feet: 5, inches: 9),
        pounds: 165,
      );

      expect(value.toStringAsFixed(2), '24.42');
    });

    test('describeBmiBand returns correct range label', () {
      expect(describeBmiBand(15.24), 'Underweight');
      expect(describeBmiBand(24.42), 'Healthy Weight Range');
      expect(describeBmiBand(29.11), 'Overweight');
      expect(describeBmiBand(35.50), 'Severely Overweight');
    });

    testWidgets('screen shows title and input labels', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: BmiScreen()));

      expect(find.text('BMI Calculator'), findsOneWidget);
      expect(find.text('Feet'), findsOneWidget);
      expect(find.text('Inches'), findsOneWidget);
      expect(find.text('weight (lbs)'), findsOneWidget);
    });

    testWidgets('valid interaction displays bmi and category', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: BmiScreen()));

      await tester.tap(find.byKey(const Key('feetSelector')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('5').last);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('inchSelector')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('9').last);
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('poundsInput')), '165');
      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();

      expect(find.text('BMI: 24.42'), findsOneWidget);
      expect(find.text('Healthy Weight Range'), findsOneWidget);
    });

    testWidgets('missing values show warnings in required order', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: BmiScreen()));

      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();
      expect(find.text('enter feet'), findsOneWidget);

      await tester.tap(find.byKey(const Key('feetSelector')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('5').last);
      await tester.pumpAndSettle();

      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();
      expect(find.text('enter inches'), findsOneWidget);

      await tester.tap(find.byKey(const Key('inchSelector')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('9').last);
      await tester.pumpAndSettle();

      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();
      expect(find.text('enter weight'), findsOneWidget);
    });
  });
}
