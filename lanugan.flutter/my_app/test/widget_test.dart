// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my_app/main.dart';

void main() {
  testWidgets('FormScreen shows fields and validates on submit', (WidgetTester tester) async {
    // Build the FormScreen inside a MaterialApp.
    await tester.pumpWidget(const MaterialApp(home: FormScreen()));

    // Ensure form fields and submit button are present.
    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Phone Number'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Submit'), findsOneWidget);

    // Tap the submit button without entering data to trigger validation.
    await tester.tap(find.widgetWithText(ElevatedButton, 'Submit'));
    await tester.pumpAndSettle();

    // Expect validation error messages to appear.
    expect(find.text('Enter Your Name'), findsOneWidget);
    expect(find.text('Enter Your Email'), findsOneWidget);
    expect(find.text('Enter Your Phone Number'), findsOneWidget);
  });
}
