import 'package:flutter_test/flutter_test.dart';
import 'package:auris_basketball_app/main.dart';

void main() {
  testWidgets('Initial screen shows initialized text', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AurisBasketballApp());

    // Verify that our initial text is shown.
    expect(find.text('Auris Basketball App - Initialized'), findsOneWidget);
  });
}
