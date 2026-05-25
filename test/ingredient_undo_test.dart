import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';

void main() {
  testWidgets('Ingredient removal and Undo functionality test', (WidgetTester tester) async {
    // Increase surface size to ensure SnackBar is visible/accessible if needed
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;

    final appState = AppState();

    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: const IngredientDetectionPage(),
        ),
      ),
    );

    // Trigger post frame callback
    await tester.pump();

    // Initial state: Loading
    expect(find.text('Finding ingredients...'), findsOneWidget);

    // Wait for simulated AI detection (2 seconds in AppState)
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Verify ingredients are listed (e.g., 'Eggs')
    expect(find.text('Eggs'), findsOneWidget);

    // Find the remove button for 'Eggs'.
    // It's the second IconButton in the first ListTile.
    final removeButton = find.byTooltip('Remove ingredient').first;
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // 'Eggs' should be gone
    expect(find.text('Eggs'), findsNothing);

    // SnackBar should be visible
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap 'Undo'
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // 'Eggs' should be back
    expect(find.text('Eggs'), findsOneWidget);
  });
}
