import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/theme/app_theme.dart';

void main() {
  testWidgets('Ingredient removal and undo test', (WidgetTester tester) async {
    // Set a larger surface size to ensure SnackBars are visible
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());
    addTearDown(() => tester.view.resetDevicePixelRatio());

    final appState = AppState();

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: appState,
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          home: const IngredientDetectionPage(),
        ),
      ),
    );

    // Initial pump to trigger post-frame callback
    await tester.pump();

    // Wait for AI detection to complete (2 seconds in AppState)
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Verify ingredients are loaded
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Cottage cheese'), findsOneWidget);

    // Tap remove button for 'Eggs' (first item)
    // Using find.byIcon as it has a tooltip now
    await tester.tap(find.byTooltip('Remove ingredient').first);
    await tester.pumpAndSettle();

    // Verify 'Eggs' is removed
    expect(find.text('Eggs'), findsNothing);

    // Verify SnackBar is shown
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap Undo
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // Verify 'Eggs' is restored
    expect(find.text('Eggs'), findsOneWidget);
  });
}
