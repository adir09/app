import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/theme/app_theme.dart';

void main() {
  testWidgets('Removing an ingredient shows SnackBar and Undo restores it', (WidgetTester tester) async {
    // Increase surface size to ensure SnackBar is visible and clickable
    tester.view.physicalSize = const Size(1080, 2400);
    addTearDown(() => tester.view.resetPhysicalSize());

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

    // Initial pump for WidgetsBinding.instance.addPostFrameCallback
    await tester.pump();

    // AppState.startIngredientDetection has a 2-second delay
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Verify initial ingredients are present
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Cottage cheese'), findsOneWidget);

    // Find and tap the remove button for the first ingredient ('Eggs')
    // We look for the first IconButton with the remove icon
    final removeButton = find.byIcon(Icons.remove_circle_outline).first;
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // Verify 'Eggs' is removed and SnackBar is shown
    expect(find.text('Eggs'), findsNothing);
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap 'Undo' action in SnackBar
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // Verify 'Eggs' is restored
    expect(find.text('Eggs'), findsOneWidget);
  });
}
