import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Shopee App Splash Screen loads', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the splash screen shows the 'shopee' text.
    expect(find.text('shopee'), findsOneWidget);
    expect(find.text('Garansi Shopee | 100% Ori'), findsOneWidget);
  });
}
