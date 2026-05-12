import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';

void main() {
  testWidgets('IngredientDetectionPage shows Undo SnackBar when removing an ingredient', (WidgetTester tester) async {
    // Set a larger surface size to ensure SnackBar is on screen
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;

    final appState = AppState();

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: appState,
        child: const MaterialApp(
          home: IngredientDetectionPage(),
        ),
      ),
    );

    // Initial load - wait for simulated AI detection
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('Eggs'), findsOneWidget);

    // Find the remove button for the first ingredient
    final removeButton = find.byTooltip('Remove ingredient').first;
    await tester.tap(removeButton);
    await tester.pump(); // Start the removal animation/setState

    // Check if SnackBar is shown
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Verify it's gone from the list
    expect(find.text('Eggs'), findsNothing);

    // Tap Undo
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // Verify it's back
    expect(find.text('Eggs'), findsOneWidget);

    // Reset surface size
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}
