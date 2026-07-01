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

  void setLoading(bool value) {
    _isLoadingOverride = value;
    notifyListeners();
  }

  void setIngredients(List<Ingredient> value) {
    _ingredientsOverride = value;
    notifyListeners();
  }

  @override
  void startIngredientDetection() {
    // Do nothing to avoid Timer
  }
}

void main() {
  testWidgets('Ingredient removal and undo test', (WidgetTester tester) async {
    final mockAppState = MockAppState();
    mockAppState.setIngredients([
      Ingredient(name: 'Eggs'),
      Ingredient(name: 'Tomato'),
      Ingredient(name: 'Cucumber'),
    ]);

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: mockAppState,
        child: const MaterialApp(
          home: IngredientDetectionPage(),
        ),
      ),
    );

    // Initial check
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Tomato'), findsOneWidget);
    expect(find.text('Cucumber'), findsOneWidget);

    // Remove Tomato (it's at index 1)
    // Find the second remove icon button
    final removeButtons = find.byIcon(Icons.remove_circle_outline);
    await tester.tap(removeButtons.at(1));
    await tester.pumpAndSettle();

    // Check it's removed
    expect(find.text('Tomato'), findsNothing);
    expect(find.text('Removed Tomato'), findsOneWidget);

    // Tap Undo
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // Check it's back
    expect(find.text('Tomato'), findsOneWidget);

    // Check order (Eggs, Tomato, Cucumber)
    final listTiles = find.byType(ListTile);
    expect(tester.widget<ListTile>(listTiles.at(0)).title, isA<Text>().having((t) => t.data, 'data', 'Eggs'));
    expect(tester.widget<ListTile>(listTiles.at(1)).title, isA<Text>().having((t) => t.data, 'data', 'Tomato'));
    expect(tester.widget<ListTile>(listTiles.at(2)).title, isA<Text>().having((t) => t.data, 'data', 'Cucumber'));
  });
}
