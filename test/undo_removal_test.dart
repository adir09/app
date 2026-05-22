import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/models/app_models.dart';

class MockAppState extends AppState {
  List<Ingredient> _mockIngredients = [];
  bool _mockLoading = false;

  @override
  bool get isLoading => _mockLoading;

  @override
  List<Ingredient> get detectedIngredients => _mockIngredients;

  void setIngredients(List<Ingredient> ingredients) {
    _mockIngredients = ingredients;
    notifyListeners();
  }

  @override
  void startIngredientDetection() {
    // Prevent real detection
  }
}

void main() {
  testWidgets('Ingredient removal and undo test', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;

    final appState = MockAppState();
    appState.setIngredients([Ingredient(name: 'Eggs'), Ingredient(name: 'Tomato')]);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ChangeNotifierProvider<AppState>.value(
            value: appState,
            child: const IngredientDetectionPage(),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Verify ingredients are loaded
    expect(find.text('Eggs'), findsOneWidget);

    // Find first remove button
    final removeButton = find.byTooltip('Remove ingredient').first;
    await tester.tap(removeButton);
    await tester.pumpAndSettle(); // Complete SnackBar animation

    // Verify 'Eggs' is gone and SnackBar is shown
    expect(find.text('Eggs'), findsNothing);
    expect(find.textContaining('Removed'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap Undo
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // Verify 'Eggs' is back
    expect(find.text('Eggs'), findsOneWidget);

    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  });
}
