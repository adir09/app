import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/models/app_models.dart';
import 'package:provider/provider.dart';

class MockAppState extends AppState {
  bool _isLoadingOverride = false;
  List<Ingredient> _ingredientsOverride = [];

  @override
  bool get isLoading => _isLoadingOverride;

  @override
  List<Ingredient> get detectedIngredients => _ingredientsOverride;

  void setLoading(bool loading) {
    _isLoadingOverride = loading;
    notifyListeners();
  }

  void setIngredients(List<Ingredient> ingredients) {
    _ingredientsOverride = ingredients;
    notifyListeners();
  }

  @override
  void startIngredientDetection() {
    // Do nothing in mock
  }
}

void main() {
  testWidgets('Removing and undoing ingredient removal works', (WidgetTester tester) async {
    // Set a larger surface size to ensure SnackBar is visible/hittable
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final mockAppState = MockAppState();
    mockAppState.setIngredients([
      Ingredient(name: 'Eggs'),
      Ingredient(name: 'Tomato'),
    ]);

    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider<AppState>.value(
          value: mockAppState,
          child: const IngredientDetectionPage(),
        ),
      ),
    );

    // Initial pump for addPostFrameCallback
    await tester.pump();

    // Verify initial state
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Tomato'), findsOneWidget);

    // Remove 'Eggs' (first IconButton with 'Remove' tooltip)
    await tester.tap(find.byTooltip('Remove').first);
    await tester.pump();

    // Verify 'Eggs' is gone and SnackBar is shown
    expect(find.text('Eggs'), findsNothing);
    expect(find.text('Removed Eggs'), findsOneWidget);

    // Tap 'Undo' - Use pumpAndSettle to ensure SnackBar is fully shown
    await tester.pumpAndSettle();
    final undoFinder = find.text('Undo');
    expect(undoFinder, findsOneWidget);

    // Sometimes tap() fails if it's still animating or slightly off,
    // we can also use the SnackBarAction directly if needed, but let's try tap first with pumpAndSettle
    await tester.tap(undoFinder);
    await tester.pumpAndSettle();

    // Verify 'Eggs' is back
    expect(find.text('Eggs'), findsOneWidget);
  });
}
