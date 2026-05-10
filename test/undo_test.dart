import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fridgy_ai/main.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';

void main() {
  testWidgets('IngredientDetectionPage Undo Test', (WidgetTester tester) async {
    final appState = AppState();

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: appState,
        child: const MaterialApp(
          home: Scaffold(body: IngredientDetectionPage()),
        ),
      ),
    );

    // Wait for AI detection to complete
    await tester.pumpAndSettle();

    // Verify initial state (e.g., Eggs should be there)
    expect(find.text('Eggs'), findsOneWidget);

    // Find the remove button for the first ingredient
    final removeButton = find.byTooltip('Remove ingredient').first;
    expect(removeButton, findsOneWidget);

    // Tap remove
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // Verify Eggs is gone
    expect(find.text('Eggs'), findsNothing);

    // Verify SnackBar with Undo is visible
    expect(find.text('Removed Eggs'), findsOneWidget);
    final undoAction = find.text('Undo');
    expect(undoAction, findsOneWidget);

    // Tap Undo
    await tester.tap(undoAction);
    await tester.pumpAndSettle();

    // Verify Eggs is back
    expect(find.text('Eggs'), findsOneWidget);
  });

  testWidgets('Accessibility tooltips test', (WidgetTester tester) async {
    final appState = AppState();
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: appState,
        child: const MaterialApp(
          home: Scaffold(body: IngredientDetectionPage()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byTooltip('Edit ingredient'), findsAtLeastNWidgets(1));
    expect(find.byTooltip('Remove ingredient'), findsAtLeastNWidgets(1));
  });
}
