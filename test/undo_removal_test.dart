import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';

void main() {
  testWidgets('Undo removal of ingredient works correctly', (WidgetTester tester) async {
    // Set a larger surface size to ensure all items are visible
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());
    addTearDown(() => tester.view.resetDevicePixelRatio());

    final appState = AppState();

    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: const IngredientDetectionPage(),
        ),
      ),
    );

    // Call pump() once to let addPostFrameCallback run
    await tester.pump();

    // Should initially be loading
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Wait for simulated AI detection (2 seconds in AppState)
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Verify loading finished
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Cottage cheese'), findsOneWidget);

    // Find remove button for 'Eggs' (first item)
    final removeButton = find.byIcon(Icons.remove_circle_outline).first;
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // Verify Eggs is gone from the list
    expect(find.text('Eggs'), findsNothing);

    // Verify SnackBar is shown with Undo action
    expect(find.text('Eggs removed'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap Undo
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // Verify Eggs is back in the list
    expect(find.text('Eggs'), findsOneWidget);

    // Verify SnackBar is gone
    expect(find.text('Eggs removed'), findsNothing);
  });

  testWidgets('Local state persists across rebuilds if appState is not loading', (WidgetTester tester) async {
    final appState = AppState();

    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: const IngredientDetectionPage(),
        ),
      ),
    );

    // Call pump() once to let addPostFrameCallback run
    await tester.pump();

    // Wait for loading to finish
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Eggs'), findsOneWidget);

    // Remove 'Eggs'
    await tester.tap(find.byIcon(Icons.remove_circle_outline).first);
    await tester.pumpAndSettle();
    expect(find.text('Eggs'), findsNothing);

    // Trigger a rebuild by notifying listeners in AppState (without changing loading state)
    // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
    appState.notifyListeners();
    await tester.pumpAndSettle();

    // Eggs should STILL be gone because it's in local state
    expect(find.text('Eggs'), findsNothing);
  });
}
