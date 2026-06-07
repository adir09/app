import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/theme/app_theme.dart';

void main() {
  testWidgets('Ingredient removal can be undone', (WidgetTester tester) async {
    // Increase surface size for SnackBar visibility if needed,
    // though usually not required for simple text presence.

    final appState = AppState();

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          home: const IngredientDetectionPage(),
        ),
      ),
    );
    // Trigger post frame callback
    await tester.pump();

    // Initial state is loading
    expect(find.text('Finding ingredients...'), findsOneWidget);

    // Wait for mock AI detection (2 seconds in AppState)
    // We use pump then pumpAndSettle to handle the Future.delayed and notifyListeners
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Check if ingredients are loaded (Eggs is usually first in mock data)
    expect(find.text('Eggs'), findsOneWidget);

    // Find removal button for the first item
    final removeButton = find.byIcon(Icons.remove_circle_outline).first;

    // Remove 'Eggs'
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // Verify 'Eggs' is gone from the UI
    expect(find.text('Eggs'), findsNothing);

    // Verify SnackBar with Undo
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap Undo
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // Verify 'Eggs' is back
    expect(find.text('Eggs'), findsOneWidget);
  });
}
