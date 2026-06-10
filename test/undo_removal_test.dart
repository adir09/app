import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fridgy_ai/models/app_models.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('Ingredient removal can be undone', (WidgetTester tester) async {
    // Set a larger surface size to ensure SnackBar is visible/accessible
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());
    addTearDown(() => tester.view.resetDevicePixelRatio());

    final appState = AppState();

    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: const IngredientDetectionPage(),
        ),
      ),
    );

    // Initial pump to trigger addPostFrameCallback
    await tester.pump();

    // Wait for AI detection to complete (2 seconds simulation)
    // Using pump(Duration) instead of pumpAndSettle because CircularProgressIndicator
    // often causes pumpAndSettle to timeout.
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(); // Final pump to reflect isLoading=false and data loaded

    // Verify initial ingredients are present
    expect(find.text('Eggs'), findsOneWidget);

    // Find the remove button for the first item ('Eggs')
    final removeButton = find.byIcon(Icons.remove_circle_outline).first;

    // Tap remove
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // Verify 'Eggs' is gone
    expect(find.text('Eggs'), findsNothing);

    // Verify SnackBar with Undo is shown
    expect(find.text('Removed Eggs'), findsOneWidget);
    final undoAction = find.text('Undo');
    expect(undoAction, findsOneWidget);

    // Tap Undo
    // Sometimes tap() on SnackBarAction in tests can be finicky if it's still animating
    // Using a direct tap on the finder
    await tester.tap(undoAction);
    await tester.pumpAndSettle();

    // Verify 'Eggs' is back
    expect(find.text('Eggs'), findsOneWidget);
  });
}
