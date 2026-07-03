import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/models/app_models.dart';
import 'package:provider/provider.dart';

class TestAppState extends AppState {
  bool _mockLoading = false;
  @override
  bool get isLoading => _mockLoading;

  void setMockLoading(bool value) {
    _mockLoading = value;
    notifyListeners();
  }

  @override
  List<Ingredient> get detectedIngredients => [
    Ingredient(name: 'Eggs'),
    Ingredient(name: 'Cottage cheese'),
  ];

  @override
  void startIngredientDetection() {
    // Override to do nothing
  }
}

void main() {
  testWidgets('Ingredient removal shows SnackBar with Undo', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());
    addTearDown(() => tester.view.resetDevicePixelRatio());

    final appState = TestAppState();

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: const MaterialApp(
          home: IngredientDetectionPage(),
        ),
      ),
    );

    await tester.pump(); // didChangeDependencies

    // Transition to loading
    appState.setMockLoading(true);
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Transition to loaded
    appState.setMockLoading(false);
    await tester.pump();
    await tester.pump();

    expect(find.text('Eggs'), findsOneWidget);

    final eggsFinder = find.ancestor(
      of: find.text('Eggs'),
      matching: find.byType(ListTile),
    );

    final removeButton = find.descendant(
      of: eggsFinder,
      matching: find.byIcon(Icons.remove_circle_outline),
    );

    await tester.tap(removeButton);
    await tester.pump(); // SnackBar appears

    expect(find.text('Eggs'), findsNothing);

    expect(find.text('Removed Eggs'), findsOneWidget);
    final undoFinder = find.text('Undo');
    expect(undoFinder, findsOneWidget);

    // Invoke the callback directly as tapping SnackBarAction is flaky in tests
    final SnackBarAction undoAction = tester.widget<SnackBarAction>(
      find.ancestor(of: undoFinder, matching: find.byType(SnackBarAction))
    );
    undoAction.onPressed();

    await tester.pump();

    expect(find.text('Eggs'), findsOneWidget);
  });
}
