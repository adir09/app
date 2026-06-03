import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';

void main() {
  testWidgets('Removing an ingredient shows SnackBar and Undo restores it', (WidgetTester tester) async {
    // Set a larger surface size to ensure the SnackBar is visible and tappable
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

    // Initial pump to trigger didChangeDependencies
    await tester.pump();

    // Wait for the simulated AI detection delay (2 seconds in AppState)
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Verify initial state
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Cottage cheese'), findsOneWidget);

    // Tap remove on the first ingredient (Eggs)
    // Find the first remove icon button
    final removeButton = find.byTooltip('Remove ingredient').first;
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // Verify ingredient is removed and SnackBar is shown
    expect(find.text('Eggs'), findsNothing);
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap Undo
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // Verify ingredient is restored
    expect(find.text('Eggs'), findsOneWidget);
  });
}
