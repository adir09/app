import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/theme/app_theme.dart';

void main() {
  testWidgets('Ingredient removal and undo test', (WidgetTester tester) async {
    // 1. Setup the app with AppState
    final appState = AppState();

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: const IngredientDetectionPage(),
        ),
      ),
    );

    // 2. Wait for AI detection to finish (2 seconds simulation)
    await tester.pump(); // Start detection
    await tester.pump(const Duration(seconds: 2)); // Simulate delay
    await tester.pump(); // Rebuild with results

    // 3. Verify initial ingredients are present
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Tomato'), findsOneWidget);

    // 4. Find and tap the remove button for the first item (Eggs)
    final removeButton = find.byTooltip('Remove ingredient').first;
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // 5. Verify Eggs is removed and SnackBar is shown
    expect(find.text('Eggs'), findsNothing);
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // 6. Tap Undo and verify Eggs is restored
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Removed Eggs'), findsNothing);
  });
}
