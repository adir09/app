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
    // No-op for test
  }
}

void main() {
  testWidgets('Removing an ingredient shows SnackBar and Undo restores it', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());
    addTearDown(() => tester.view.resetDevicePixelRatio());

    final mockAppState = MockAppState();
    mockAppState.setMockLoading(true);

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

    // Finish loading
    mockAppState.setMockIngredients([
      Ingredient(name: 'Tomato'),
      Ingredient(name: 'Cucumber'),
    ]);
    mockAppState.setMockLoading(false);
    await tester.pumpAndSettle();

    expect(find.text('Tomato'), findsOneWidget);
    expect(find.text('Cucumber'), findsOneWidget);

    // Remove Tomato
    final removeButtons = find.byTooltip('Remove ingredient');
    await tester.tap(removeButtons.first);
    await tester.pump(); // Start SnackBar animation

    expect(find.text('Tomato'), findsNothing);
    expect(find.text('Removed Tomato'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap Undo
    final undoFinder = find.byType(SnackBarAction);
    expect(undoFinder, findsOneWidget);
    final undoAction = tester.widget<SnackBarAction>(undoFinder);
    undoAction.onPressed();
    await tester.pumpAndSettle();

    expect(find.text('Tomato'), findsOneWidget);
    expect(find.text('Cucumber'), findsOneWidget);

    // Check order (Tomato was first)
    final listTiles = find.byType(ListTile);
    expect((tester.widget(listTiles.at(0)) as ListTile).title, isA<Text>().having((t) => t.data, 'data', 'Tomato'));
  });
}
