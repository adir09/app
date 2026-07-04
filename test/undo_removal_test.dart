import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/models/app_models.dart';

class MockAppState extends AppState {
  bool _mockLoading = false;
  List<Ingredient> _mockIngredients = [];

  @override
  bool get isLoading => _mockLoading;

  @override
  List<Ingredient> get detectedIngredients => _mockIngredients;

  void setMockLoading(bool value) {
    _mockLoading = value;
    notifyListeners();
  }

  void setMockIngredients(List<Ingredient> ingredients) {
    _mockIngredients = ingredients;
    notifyListeners();
  }

  @override
  void startIngredientDetection() {
    // No-op for testing
  }
}

void main() {
  testWidgets('Removing an ingredient shows SnackBar and Undo works', (WidgetTester tester) async {
    // Set a larger physical size to ensure SnackBar is on screen
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());
    addTearDown(() => tester.view.resetDevicePixelRatio());

    final mockAppState = MockAppState();

    // Start with loading
    mockAppState.setMockLoading(true);

    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider<AppState>.value(
          value: mockAppState,
          child: const IngredientDetectionPage(),
        ),
      ),
    );

    // Transition to loaded with ingredients
    mockAppState.setMockIngredients([
      Ingredient(name: 'Eggs'),
      Ingredient(name: 'Tomato'),
    ]);
    mockAppState.setMockLoading(false);

    await tester.pumpAndSettle();

    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Tomato'), findsOneWidget);

    // Remove Eggs
    await tester.tap(find.byIcon(Icons.remove_circle_outline).first);
    await tester.pump(); // Start animation

    expect(find.text('Eggs'), findsNothing);
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap Undo - Use SnackBarAction directly if tap fails or use warnIfMissed
    final undoAction = tester.widget<SnackBarAction>(find.byType(SnackBarAction));
    undoAction.onPressed();
    await tester.pumpAndSettle();

    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Tomato'), findsOneWidget);
  });
}
