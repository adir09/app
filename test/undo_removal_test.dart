import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('Ingredient removal and undo works correctly', (WidgetTester tester) async {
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

    // AppState.startIngredientDetection has a 2-second delay
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Verify ingredients are loaded
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Cottage cheese'), findsOneWidget);

    // Find and tap the remove button for the first ingredient ('Eggs')
    final removeButton = find.byTooltip('Remove ingredient').first;
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // Verify 'Eggs' is gone and SnackBar is shown
    expect(find.text('Eggs'), findsNothing);
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap 'Undo'
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // Verify 'Eggs' is back
    expect(find.text('Eggs'), findsOneWidget);
  });
}
