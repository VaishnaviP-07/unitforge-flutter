import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:unit_forge/app.dart';
import 'package:unit_forge/widgets/result_card.dart';

void main() {
  testWidgets('app shows a live result and swaps units', (tester) async {
    await tester.pumpWidget(const UnitForgeApp());
    expect(find.text('UnitForge'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '2000');
    await tester.pumpAndSettle();
    expect(find.descendant(of: find.byType(ResultCard), matching: find.text('2')), findsOneWidget);
    await tester.ensureVisible(find.text('Swap units'));
    await tester.tap(find.text('Swap units'));
    await tester.pumpAndSettle();
    expect(find.descendant(of: find.byType(ResultCard), matching: find.text('2000')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
