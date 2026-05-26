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
    // Do nothing by default in mock
  }
}

void main() {
  testWidgets('IngredientDetectionPage shows tooltips and supports Undo removal', (WidgetTester tester) async {
    final appState = MockAppState();
    appState.setMockLoading(true);

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: MaterialApp(
          home: const IngredientDetectionPage(),
        ),
      ),
    );

    // Verify loading state
    expect(find.text('Finding ingredients...'), findsOneWidget);

    // Transition to loaded state
    appState.setMockIngredients([Ingredient(name: 'Eggs'), Ingredient(name: 'Cottage cheese')]);
    appState.setMockLoading(false);
    await tester.pumpAndSettle();

    // Verify ingredients are loaded
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Cottage cheese'), findsOneWidget);

    // Verify tooltips exist
    expect(find.byTooltip('Edit ingredient'), findsAtLeastNWidgets(1));
    expect(find.byTooltip('Remove ingredient'), findsAtLeastNWidgets(1));
    expect(find.byTooltip('Add ingredient manually'), findsOneWidget);

    // Remove 'Eggs'
    final removeButton = find.descendant(
      of: find.ancestor(of: find.text('Eggs'), matching: find.byType(Card)),
      matching: find.byTooltip('Remove ingredient'),
    );

    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // Verify 'Eggs' is gone
    expect(find.text('Eggs'), findsNothing);

    // Verify SnackBar with Undo appears
    expect(find.text('Removed Eggs'), findsOneWidget);

    // Check for "Undo" using find.byWidgetPredicate to be case-insensitive if needed
    final undoFinder = find.byWidgetPredicate((widget) {
      if (widget is Text) {
        return widget.data?.toUpperCase() == 'UNDO';
      }
      return false;
    });
    expect(undoFinder, findsOneWidget);

    // Tap Undo
    await tester.tap(undoFinder);
    await tester.pumpAndSettle();

    // Verify 'Eggs' is back
    expect(find.text('Eggs'), findsOneWidget);
  });
}
