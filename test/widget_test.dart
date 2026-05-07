// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:fridgy_ai/main.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';

void main() {
  testWidgets('App starts smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => AppState(),
        child: const FridgyAIApp(),
      ),
    );

    // Verify that our app starts and shows the welcome screen.
    expect(find.text('FridgyAI'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });
}
