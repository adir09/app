import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';

void main() {
  testWidgets('Removing ingredient shows SnackBar and Undo restores it', (WidgetTester tester) async {
    // 1. Setup AppState with mock data
    final appState = AppState();

    // We need to wait for the simulated 2s delay in startIngredientDetection
    // but in a test we can also just manually set the state.
    // However, let's test the real flow.

    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: const IngredientDetectionPage(),
        ),
      ),
    );

    // Process post-frame callback
    await tester.pump();

    // Initial state is loading
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Wait for the simulated delay in startIngredientDetection (2 seconds)
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(); // Handle post frame callback

    // Now we should see the list
    expect(find.text('Eggs'), findsOneWidget);

    // 2. Remove an item (e.g., 'Eggs')
    final removeButton = find.byTooltip('Remove ingredient').first;
    await tester.tap(removeButton);
    await tester.pump(); // Trigger rebuild for removal

    expect(find.text('Eggs'), findsNothing);
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // 3. Tap Undo
    // Using tester.widget<SnackBarAction>(...).onPressed!() because tap() might fail if SnackBar is off-screen
    final undoAction = tester.widget<SnackBarAction>(find.byType(SnackBarAction));
    undoAction.onPressed();
    await tester.pump(); // Trigger rebuild for undo

    // 4. Verify item is restored at the same index (index 0)
    expect(find.text('Eggs'), findsOneWidget);

    // Check if it's the first item in the list again
    final firstIngredientText = find.descendant(
      of: find.byType(ListTile).first,
      matching: find.byType(Text),
    ).evaluate().first.widget as Text;

    expect(firstIngredientText.data, 'Eggs');
  });
}
