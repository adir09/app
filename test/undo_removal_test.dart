import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';

void main() {
  testWidgets('Removing an ingredient and undoing it works', (WidgetTester tester) async {
    // Increase surface size to ensure all widgets are visible and tappable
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

    // Trigger post frame callback
    await tester.pump();

    // Initial state is loading
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Wait for simulated AI detection (2 seconds in AppState)
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Eggs'), findsOneWidget);

    // Tap remove on the first ingredient (Eggs)
    await tester.tap(find.byTooltip('Remove ingredient').first);
    await tester.pumpAndSettle();

    expect(find.text('Eggs'), findsNothing);
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap Undo - use a more robust way to find and tap the SnackBarAction
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    expect(find.text('Eggs'), findsOneWidget);
  });
}
