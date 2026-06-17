import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/theme/app_theme.dart';

void main() {
  testWidgets('IngredientDetectionPage preserves local state and supports undo', (WidgetTester tester) async {
    // Set a larger surface size to ensure all items are rendered in ListView
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());
    addTearDown(() => tester.view.resetDevicePixelRatio());

    // 1. Setup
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

    // Initial pump to trigger addPostFrameCallback
    await tester.pump();

    // Verify loading state
    expect(find.text('Finding ingredients...'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // 2. Wait for AI detection to complete (mock delay is 2s)
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Verify ingredients are loaded (10 items in mock data)
    expect(find.byType(ListTile), findsNWidgets(10));
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Cottage cheese'), findsOneWidget);

    // 3. Remove an ingredient
    final removeButton = find.byTooltip('Remove ingredient').first;
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // Verify it's removed
    expect(find.text('Eggs'), findsNothing);
    expect(find.byType(ListTile), findsNWidgets(9));

    // Verify SnackBar is shown
    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.text('Removed Eggs'), findsOneWidget);

    // 4. Undo the removal
    final undoAction = find.text('Undo');
    expect(undoAction, findsOneWidget);

    // Direct invocation of onPressed as tap might be tricky with animations
    await tester.tap(undoAction);
    await tester.pumpAndSettle();

    // Verify it's back
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.byType(ListTile), findsNWidgets(10));

    // Verify it's at the top (index 0)
    final firstTile = tester.widget<ListTile>(find.byType(ListTile).first);
    expect((firstTile.title as Text).data, 'Eggs');
  });

  testWidgets('IngredientDetectionPage maintains local edits across rebuilds', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());
    addTearDown(() => tester.view.resetDevicePixelRatio());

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

    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Remove first item
    await tester.tap(find.byTooltip('Remove ingredient').first);
    await tester.pumpAndSettle();
    expect(find.text('Eggs'), findsNothing);

    // Trigger a rebuild by updating something in AppState
    appState.notifyListeners();
    await tester.pumpAndSettle();

    // Verify 'Eggs' is still gone (local state preserved)
    expect(find.text('Eggs'), findsNothing);
    expect(find.byType(ListTile), findsNWidgets(9));
  });
}
