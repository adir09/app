import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/providers/app_state.dart';

void main() {
  testWidgets('IngredientDetectionPage should allow removing and undoing removal', (WidgetTester tester) async {
    final appState = AppState();

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: const MaterialApp(
          home: IngredientDetectionPage(),
        ),
      ),
    );

    // Initial pump to trigger addPostFrameCallback if any
    await tester.pump();

    // Wait for simulated AI detection (2 seconds in AppState)
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Verify ingredients are listed
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Cottage cheese'), findsOneWidget);

    // Find the remove button for the first ingredient ('Eggs')
    // It's the second IconButton in the first ListTile's trailing Row
    final removeButton = find.byIcon(Icons.remove_circle_outline).first;
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // Verify 'Eggs' is gone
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
