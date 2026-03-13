// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_test_mobile_app/main.dart';

void main() {
  testWidgets('shows firebase setup guide when initialization fails', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MyApp(initializationError: 'Firebase config missing'),
    );

    expect(find.text('Firebase ยังไม่ถูกตั้งค่า'), findsOneWidget);
    expect(find.textContaining('GoogleService-Info.plist'), findsOneWidget);
  });
}
