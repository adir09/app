import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/models/app_models.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:provider/provider.dart';

class MockAppState extends AppState {
  bool _mockLoading = true;
  @override
  bool get isLoading => _mockLoading;

  @override
  List<Ingredient> get detectedIngredients => [
    Ingredient(name: 'Eggs'),
    Ingredient(name: 'Cottage cheese'),
  ];

  void setMockLoading(bool value) {
    _mockLoading = value;
    notifyListeners();
  }

  @override
  void startIngredientDetection() {
    // Do nothing or set loading if desired
  }
}

void main() {
  testWidgets('IngredientDetectionPage shows tooltips and supports undo removal', (WidgetTester tester) async {
    final mockAppState = MockAppState();

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: mockAppState,
        child: const MaterialApp(
          home: IngredientDetectionPage(),
        ),
      ),
    );

    // Verify loading state
    expect(find.text('Finding ingredients...'), findsOneWidget);

    // Stop loading
    mockAppState.setMockLoading(false);
    await tester.pumpAndSettle();

    // Check if ingredients are loaded
    expect(find.text('Eggs'), findsOneWidget);

    // Check for tooltips
    expect(find.byTooltip('Edit ingredient'), findsWidgets);
    expect(find.byTooltip('Remove ingredient'), findsWidgets);

    // Remove the first ingredient (Eggs)
    final removeButton = find.byTooltip('Remove ingredient').first;
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // Verify 'Eggs' is gone
    expect(find.text('Eggs'), findsNothing);

    // Verify SnackBar with Undo action is shown
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap Undo
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // Verify 'Eggs' is back
    expect(find.text('Eggs'), findsOneWidget);
  });
}
