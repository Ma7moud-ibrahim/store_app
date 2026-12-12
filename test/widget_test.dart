// Smoke test for a shared widget in this app.

import 'package:app_store/widget/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('CustomButton shows its label and reports taps', (
    WidgetTester tester,
  ) async {
    var taps = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButton(
            text: 'Update',
            color: const Color.fromARGB(255, 17, 96, 241),
            icon: Icons.arrow_forward,
            onPressed: () => taps++,
          ),
        ),
      ),
    );

    expect(find.text('Update'), findsOneWidget);
    expect(find.byIcon(Icons.arrow_forward), findsOneWidget);

    await tester.tap(find.text('Update'));
    await tester.pump();

    expect(taps, 1);
  });
}
