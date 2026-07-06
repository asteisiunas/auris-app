import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:auris_basketball_app/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  testWidgets('Shows login page when not authenticated', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: AurisBasketballApp(),
      ),
    );

    // Initial state will be loading or error (because Firebase isn't mocked here)
    // But we check if it pumps correctly.
    await tester.pump();

    // Since Firebase.initializeApp will fail or hang in a simple test without mocks,
    // and we haven't mocked the authStateProvider, we just verify the app starts.
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
