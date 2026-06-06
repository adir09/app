import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/theme/app_theme.dart';

void main() {
  testWidgets('Removing an ingredient shows SnackBar with Undo and restores item', (WidgetTester tester) async {
    // Set a larger virtual surface size to ensure SnackBars are visible and tappable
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

    // Initial pump to trigger didChangeDependencies and the addPostFrameCallback
    await tester.pump();
    await tester.pump(); // This second pump allows the post frame callback to execute

    // AppState.startIngredientDetection has a 2-second delay
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Verify initial state (Eggs is the first ingredient in mock data)
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Cottage cheese'), findsOneWidget);

    // Find the first remove button
    final removeButtons = find.byIcon(Icons.remove_circle_outline);
    expect(removeButtons, findsAtLeastNWidgets(2));

    // Tap the first remove button (Eggs)
    await tester.tap(removeButtons.first);
    await tester.pump(); // Start SnackBar animation

    // Verify item is removed from UI
    expect(find.text('Eggs'), findsNothing);

    // Verify SnackBar is shown
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap Undo
    final undoAction = find.byType(SnackBarAction);
    expect(undoAction, findsOneWidget);
    tester.widget<SnackBarAction>(undoAction).onPressed();
    await tester.pump();

    // Verify item is restored
    expect(find.text('Eggs'), findsOneWidget);
  });

  testWidgets('IngredientDetectionPage has accessibility tooltips', (WidgetTester tester) async {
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
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Edit ingredient'), findsAtLeastNWidgets(1));
    expect(find.byTooltip('Remove ingredient'), findsAtLeastNWidgets(1));
  });
}
