import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/theme/app_theme.dart';

void main() {
  testWidgets('Undo removal and empty state test', (WidgetTester tester) async {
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

    // Trigger the addPostFrameCallback
    await tester.pump();

    // Initial state should be loading
    expect(find.text('Finding ingredients...'), findsOneWidget);

    // Wait for AI detection simulation (2 seconds in AppState)
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Check that ingredients are loaded (e.g., 'Eggs' from mock data)
    expect(find.text('Eggs'), findsOneWidget);

    // Find and tap the remove button for the first item
    final removeButton = find.byTooltip('Remove').first;
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // Verify ingredient is gone and SnackBar is shown
    expect(find.text('Eggs'), findsNothing);
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap Undo
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // Verify ingredient is back
    expect(find.text('Eggs'), findsOneWidget);

    // Now remove all ingredients to test empty state
    // (There are 10 ingredients in mock data)
    for (int i = 0; i < 10; i++) {
      await tester.tap(find.byTooltip('Remove').first);
      await tester.pump(); // Just pump to trigger removal
    }
    await tester.pumpAndSettle();

    // Verify empty state
    expect(find.text('No ingredients detected'), findsOneWidget);
    expect(find.text('Scan Again'), findsOneWidget);
  });
}
