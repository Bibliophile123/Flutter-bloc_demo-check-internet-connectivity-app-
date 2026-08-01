import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_demo/main.dart';

void main() {
  testWidgets('Homepage render test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that Homepage renders with title and loading text.
    expect(find.text('Homepage'), findsOneWidget);
    expect(find.text('Loading...'), findsOneWidget);
  });
}
