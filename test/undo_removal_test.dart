import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('Ingredient removal and undo test', (WidgetTester tester) async {
    // Increase surface size to ensure all widgets are visible
    tester.view.physicalSize = const Size(1080, 2400);
    addTearDown(() => tester.view.resetPhysicalSize());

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

    // Verify loading state
    expect(find.text('Finding ingredients...'), findsOneWidget);

    // Wait for simulated AI detection (2 seconds)
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Verify ingredients are loaded
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Tomato'), findsOneWidget);

    // Find the remove button for 'Eggs'
    // It's the second IconButton in the first card (index 0)
    final removeButtons = find.byTooltip('Remove ingredient');
    expect(removeButtons, findsAtLeastNWidgets(2));

    // Tap remove on the first one (Eggs)
    await tester.tap(removeButtons.first);
    await tester.pumpAndSettle();

    // Verify 'Eggs' is gone
    expect(find.text('Eggs'), findsNothing);

    // Verify SnackBar is shown
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap Undo
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // Verify 'Eggs' is back
    expect(find.text('Eggs'), findsOneWidget);
  });
}
