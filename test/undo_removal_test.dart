import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('Ingredient removal and undo test', (WidgetTester tester) async {
    // Increase surface size to ensure SnackBar is visible/interactable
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

    // Allow the post-frame callback to run
    await tester.pump();

    // Wait for the simulated AI detection (2 seconds in AppState)
    await tester.pump(const Duration(seconds: 2));
    // Wait for the next frame where _ingredients is initialized in build
    await tester.pump();

    // Verify ingredients are loaded
    expect(find.text('Eggs'), findsOneWidget);

    // Find and tap the remove button for the first item ('Eggs')
    final removeButton = find.byIcon(Icons.remove_circle_outline).first;
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // Verify 'Eggs' is gone
    expect(find.text('Eggs'), findsNothing);

    // Verify SnackBar with Undo action is shown
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap Undo
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // Verify 'Eggs' is back
    expect(find.text('Eggs'), findsOneWidget);
  });
}
