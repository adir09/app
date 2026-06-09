import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('Ingredient removal and undo test', (WidgetTester tester) async {
    final appState = AppState();

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: const MaterialApp(
          home: IngredientDetectionPage(),
        ),
      ),
    );

    // Execute the post-frame callback
    await tester.pump();

    // Initial state: loading
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Wait for AI detection simulation (2 seconds)
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Verify ingredients are listed
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Cottage cheese'), findsOneWidget);

    // Find first remove button and tap it
    final removeButtons = find.byTooltip('Remove ingredient');
    await tester.tap(removeButtons.first);
    await tester.pumpAndSettle();

    // Verify 'Eggs' is gone (it was first in mock data)
    expect(find.text('Eggs'), findsNothing);

    // Verify SnackBar with Undo is shown
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap Undo
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // Verify 'Eggs' is back
    expect(find.text('Eggs'), findsOneWidget);
  });
}
