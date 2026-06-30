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

  @override
  void startIngredientDetection() {
    // Do nothing in mock or immediately update state if needed
  }

  void setMockData(bool loading, List<Ingredient> ingredients) {
    _mockLoading = loading;
    _mockIngredients = ingredients;
    notifyListeners();
  }
}

void main() {
  testWidgets('Undo removal of ingredient works correctly', (WidgetTester tester) async {
    final mockAppState = MockAppState();

    // Set data BEFORE pumping widget
    mockAppState.setMockData(false, [Ingredient(name: 'Eggs'), Ingredient(name: 'Milk')]);

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: mockAppState,
        child: const MaterialApp(
          home: IngredientDetectionPage(),
        ),
      ),
    );

    // Initial pump to allow addPostFrameCallback to run and any subsequent builds
    await tester.pump();

    // Verify ingredients are displayed
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Milk'), findsOneWidget);

    // 3. Remove 'Eggs'
    final removeButton = find.byTooltip('Remove').first;
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // Verify 'Eggs' is gone and SnackBar is shown
    expect(find.text('Eggs'), findsNothing);
    expect(find.text('Removed Eggs'), findsOneWidget);

    // 4. Tap 'Undo'
    final undoButton = find.text('Undo');
    await tester.tap(undoButton);
    await tester.pumpAndSettle();

    // Verify 'Eggs' is back
    expect(find.text('Eggs'), findsOneWidget);
  });
}
