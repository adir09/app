import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';

void main() {
  testWidgets('Removing an ingredient shows SnackBar and Undo restores it', (WidgetTester tester) async {
    // Set a larger surface size to ensure SnackBars are visible/reachable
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

    // Initial pump to trigger addPostFrameCallback
    await tester.pump();

    // Fast-forward through simulation delay (2 seconds)
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Verify initial state (e.g. Eggs is there)
    expect(find.text('Eggs'), findsOneWidget);

    // Find and tap the remove button for the first ingredient
    // We can find it by tooltip "Remove ingredient"
    final removeButton = find.byTooltip('Remove ingredient').first;
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // Verify ingredient is removed from UI
    expect(find.text('Eggs'), findsNothing);

    // Verify SnackBar is shown
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap Undo
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // Verify ingredient is restored
    expect(find.text('Eggs'), findsOneWidget);
  });
}
