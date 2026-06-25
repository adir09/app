import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/models/app_models.dart';

class MockAppState extends AppState {
  bool _isLoading = false;
  List<Ingredient> _detectedIngredients = [];

  MockAppState({required bool isLoading, required List<Ingredient> ingredients})
    : _isLoading = isLoading, _detectedIngredients = ingredients;

  @override
  bool get isLoading => _isLoading;

  @override
  List<Ingredient> get detectedIngredients => _detectedIngredients;

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void setDetectedIngredients(List<Ingredient> ingredients) {
    _detectedIngredients = ingredients;
    notifyListeners();
  }
}

void main() {
  testWidgets('Removing an ingredient shows SnackBar and Undo restores it', (WidgetTester tester) async {
    // Set a larger surface size to ensure SnackBar is visible and clickable
    tester.view.physicalSize = const Size(1080, 2400);
    addTearDown(() => tester.view.resetPhysicalSize());

    final mockAppState = MockAppState(
      isLoading: true,
      ingredients: [],
    );

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: mockAppState,
        child: const MaterialApp(
          home: IngredientDetectionPage(),
        ),
      ),
    );

    // Initial state is loading
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Transition to loaded
    mockAppState.setDetectedIngredients([Ingredient(name: 'Eggs'), Ingredient(name: 'Tomato')]);
    mockAppState.setLoading(false);

    // Pump to process the change
    await tester.pump(); // build() sees isLoading=false and wasLoading=true, initializes _ingredients
    await tester.pump(); // build() runs with initialized _ingredients

    // Verify ingredients are displayed
    expect(find.text('Eggs'), findsOneWidget);

    // Find and tap remove button for Eggs
    final removeButton = find.byTooltip('Remove ingredient').first;
    await tester.tap(removeButton);
    await tester.pump(); // Start SnackBar animation

    // Verify removed from UI
    expect(find.text('Eggs'), findsNothing);
    expect(find.byType(SnackBar), findsOneWidget);

    // Use a more robust way to tap Undo
    final snackBarAction = tester.widget<SnackBarAction>(find.byType(SnackBarAction));
    snackBarAction.onPressed();
    await tester.pump();

    // Verify restored
    expect(find.text('Eggs'), findsOneWidget);
  });
}
