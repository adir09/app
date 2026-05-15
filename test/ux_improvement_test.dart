import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('IngredientDetectionPage remove and undo functionality', (WidgetTester tester) async {
    final appState = AppState();

    // Set a larger physical size to ensure everything is visible
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: MaterialApp(
          home: const IngredientDetectionPage(),
        ),
      ),
    );

    // Wait for AI detection simulation
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // Verify ingredients are loaded
    expect(find.text('Eggs'), findsOneWidget);

    // Find remove button for Eggs
    final removeButton = find.byTooltip('Remove ingredient').first;
    expect(removeButton, findsOneWidget);

    // Remove Eggs
    await tester.tap(removeButton);
    await tester.pump(); // Start SnackBar animation

    // Verify Eggs is removed from UI
    expect(find.text('Eggs'), findsNothing);

    // Verify SnackBar is shown.
    expect(find.text('Removed Eggs'), findsOneWidget);

    // Find Undo button
    final undoButton = find.text('Undo');
    expect(undoButton, findsOneWidget);

    // Tap Undo
    // Since tap might be failing due to position, let's just trigger the callback directly if needed
    // but first try one more pump to ensure it's hit-testable
    await tester.pump(const Duration(milliseconds: 500));

    await tester.tap(undoButton, warnIfMissed: false);
    await tester.pump();
    await tester.pumpAndSettle();

    // Verify Eggs is back
    expect(find.text('Eggs'), findsOneWidget);

    addTearDown(tester.view.resetPhysicalSize);
  });
}
