import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';

void main() {
  testWidgets('Removing an ingredient and clicking Undo restores it', (WidgetTester tester) async {
    // Set a larger surface size to ensure all widgets are visible
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;

    final appState = AppState();

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: const MaterialApp(
          home: IngredientDetectionPage(),
        ),
      ),
    );

    // Wait for the simulated AI detection delay (2 seconds)
    // We need to pump once to start the post frame callback if any,
    // then wait 2 seconds, then pump again.
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Verify initial state - 'Eggs' should be present
    expect(find.text('Eggs'), findsOneWidget);

    // Find the remove button for the first ingredient ('Eggs')
    final removeButton = find.byTooltip('Remove Ingredient').first;
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // 'Eggs' should be removed from the list
    expect(find.text('Eggs'), findsNothing);

    // Verify SnackBar is shown
    expect(find.text('Removed Eggs'), findsOneWidget);

    // Find and tap the 'Undo' action in the SnackBar
    final undoAction = find.text('Undo');
    expect(undoAction, findsOneWidget);
    await tester.tap(undoAction);
    await tester.pumpAndSettle();

    // 'Eggs' should be restored
    expect(find.text('Eggs'), findsOneWidget);

    // Clean up: reset physical size
    addTearDown(tester.view.resetPhysicalSize);
  });
}
