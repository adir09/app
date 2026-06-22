import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';

void main() {
  testWidgets('IngredientDetectionPage should have tooltips and undo functionality', (WidgetTester tester) async {
    // Increase surface size to ensure SnackBar is visible and tappable
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());
    addTearDown(() => tester.view.resetDevicePixelRatio());

    final appState = AppState();

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: appState,
        child: const MaterialApp(
          home: IngredientDetectionPage(),
        ),
      ),
    );

    // Initial state should be loading

    // Wait for mock detection to complete (2 seconds)
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Verify ingredients are listed
    expect(find.text('Eggs'), findsOneWidget);

    // Check for tooltips on the IconButton widgets
    final editIconButton = find.ancestor(
      of: find.byIcon(Icons.edit_outlined),
      matching: find.byType(IconButton),
    ).first;

    final removeIconButton = find.ancestor(
      of: find.byIcon(Icons.remove_circle_outline),
      matching: find.byType(IconButton),
    ).first;

    expect(tester.widget<IconButton>(editIconButton).tooltip, 'Edit ingredient');
    expect(tester.widget<IconButton>(removeIconButton).tooltip, 'Remove ingredient');

    // Tap remove on the first item
    await tester.tap(removeIconButton);
    await tester.pump();

    // Verify item is removed from UI
    expect(find.text('Eggs'), findsNothing);

    // Verify SnackBar with Undo is shown
    expect(find.text('Removed Eggs'), findsOneWidget);
    final undoButton = find.text('Undo');
    expect(undoButton, findsOneWidget);

    // Tap Undo - use a more robust way to trigger the action if tap fails
    // or just ensure pumpAndSettle if there's animation
    await tester.pumpAndSettle();
    await tester.tap(undoButton, warnIfMissed: false);
    await tester.pump();

    // Verify item is restored
    expect(find.text('Eggs'), findsOneWidget);
  });
}
