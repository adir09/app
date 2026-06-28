import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/models/app_models.dart';

void main() {
  testWidgets('Ingredient removal and undo functionality works', (WidgetTester tester) async {
    // 1. Build the widget with a provider
    final appState = AppState();
    appState.startIngredientDetection();

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: const MaterialApp(
          home: IngredientDetectionPage(),
        ),
      ),
    );

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Verify ingredients are loaded (10 from mock data)
    // Note: Default tester size might limit visibility in ListView
    expect(find.text('Eggs'), findsOneWidget);

    // 2. Remove an ingredient
    final removeButton = find.byTooltip('Remove').first;
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // Verify ingredient is removed from UI
    expect(find.text('Eggs'), findsNothing);

    // Verify SnackBar with Undo is shown
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // 3. Tap Undo
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // Verify ingredient is restored
    expect(find.text('Eggs'), findsOneWidget);
  });

  testWidgets('Empty state logic is working', (WidgetTester tester) async {
    final appState = AppState();
    appState.startIngredientDetection();

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: const MaterialApp(
          home: IngredientDetectionPage(),
        ),
      ),
    );

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Remove all ingredients
    // We'll find all remove buttons.
    while (tester.any(find.byTooltip('Remove'))) {
      await tester.tap(find.byTooltip('Remove').first);
      await tester.pump();
    }
    await tester.pumpAndSettle();

    // Verify all removed
    expect(tester.any(find.byType(Card)), isFalse);
  });
}
