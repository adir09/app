import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/models/app_models.dart';

void main() {
  testWidgets('Removing an ingredient shows SnackBar and Undo works', (WidgetTester tester) async {
    // Increase surface size to ensure SnackBar is visible/hittable
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());
    addTearDown(() => tester.view.resetDevicePixelRatio());

    final appState = AppState();

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: const MaterialApp(
          home: IngredientDetectionPage(),
        ),
      ),
    );

    // Initial state: loading
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // The startIngredientDetection is called in addPostFrameCallback
    await tester.pump();

    // Wait for simulated AI detection (2 seconds in AppState)
    await tester.pump(const Duration(seconds: 2));
    // AppState notifies listeners, we need to pump to see the changes
    await tester.pump();

    // Verify ingredients are listed (mock data has 10 ingredients)
    expect(find.byType(ListTile), findsAtLeastNWidgets(5));
    final initialFirstIngredient = find.text('Eggs');
    expect(initialFirstIngredient, findsOneWidget);

    // Tap remove on the first ingredient ('Eggs')
    final removeButton = find.byIcon(Icons.remove_circle_outline).first;
    await tester.tap(removeButton);
    await tester.pump(); // Start SnackBar animation

    // Verify 'Eggs' is gone from the list
    expect(find.text('Eggs'), findsNothing);

    // Verify SnackBar is shown
    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.text('Removed Eggs'), findsOneWidget);

    // Tap Undo
    final undoAction = find.text('Undo');
    expect(undoAction, findsOneWidget);

    // Using tester.widget to access the SnackBarAction and call its onPressed
    // directly as SnackBars can sometimes be tricky to hit in tests
    final SnackBarAction action = tester.widget<SnackBarAction>(find.byType(SnackBarAction));
    action.onPressed();

    await tester.pumpAndSettle();

    // Verify 'Eggs' is back
    expect(find.text('Eggs'), findsOneWidget);
  });
}
