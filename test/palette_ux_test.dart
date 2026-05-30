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
    // Do nothing in mock
  }
}

void main() {
  testWidgets('IngredientDetectionPage shows undo snackbar when ingredient is removed', (WidgetTester tester) async {
    // Set a larger surface size for SnackBar visibility
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());
    addTearDown(() => tester.view.resetDevicePixelRatio());

    final mockAppState = MockAppState();
    mockAppState.setMockLoading(true);

    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider<AppState>.value(
          value: mockAppState,
          child: const IngredientDetectionPage(),
        ),
      ),
    );

    // Initial loading state
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Finding ingredients...'), findsOneWidget);

    // Transition to loaded state
    mockAppState.setMockLoading(false);
    mockAppState.setMockIngredients([
      Ingredient(name: 'Eggs'),
      Ingredient(name: 'Tomato'),
    ]);

    await tester.pump(); // Allow didChangeDependencies to run and see the state change

    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Tomato'), findsOneWidget);

    // Find and tap the remove button for 'Eggs'
    final removeButtons = find.byTooltip('Remove ingredient');
    expect(removeButtons, findsNWidgets(2));

    await tester.tap(removeButtons.first);
    await tester.pumpAndSettle();

    // Verify 'Eggs' is removed
    expect(find.text('Eggs'), findsNothing);
    expect(find.text('Tomato'), findsOneWidget);

    // Verify SnackBar is shown
    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap UNDO
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // Verify 'Eggs' is restored
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Tomato'), findsOneWidget);
  });
}
