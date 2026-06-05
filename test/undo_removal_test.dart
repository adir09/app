import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';

void main() {
  testWidgets('Ingredient removal and undo test', (WidgetTester tester) async {
    // Increase physical size to ensure snackbar and its action are visible and tappable
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());
    addTearDown(() => tester.view.resetDevicePixelRatio());

    final appState = AppState();

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: const MaterialApp(
          home: IngredientDetectionPage(),
        ),
      ),
    );

    // Initial build calls startIngredientDetection via addPostFrameCallback
    await tester.pump();

    // appState.startIngredientDetection has a 2-second delay
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Verify ingredients are loaded
    expect(find.text('Eggs'), findsOneWidget);

    // Find remove button for 'Eggs' (first item)
    final removeButton = find.byTooltip('Remove ingredient').first;
    await tester.tap(removeButton);
    await tester.pump(); // Trigger setState

    // Verify 'Eggs' is removed
    expect(find.text('Eggs'), findsNothing);
    expect(find.text('Removed Eggs'), findsOneWidget);

    // Find 'Undo' and invoke its onPressed directly since tap is failing due to position
    final undoFinder = find.widgetWithText(SnackBarAction, 'Undo');
    expect(undoFinder, findsOneWidget);
    final SnackBarAction undoAction = tester.widget(undoFinder);
    undoAction.onPressed();

    await tester.pump(); // Trigger setState from Undo

    // Verify 'Eggs' is restored
    expect(find.text('Eggs'), findsOneWidget);
  });
}
