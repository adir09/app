import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/models/app_models.dart';

class MockAppState extends AppState {
  bool _mockIsLoading = false;
  List<Ingredient> _mockDetectedIngredients = [];

  @override
  bool get isLoading => _mockIsLoading;

  @override
  List<Ingredient> get detectedIngredients => _mockDetectedIngredients;

  void setMockData(List<Ingredient> ingredients, bool loading) {
    _mockDetectedIngredients = ingredients;
    _mockIsLoading = loading;
    notifyListeners();
  }

  @override
  void startIngredientDetection() {
    // Do nothing or set state as needed for test
  }
}

void main() {
  testWidgets('Removing an ingredient shows SnackBar with Undo and restores it', (WidgetTester tester) async {
    // Set a larger surface size to ensure SnackBar and other elements are on-screen
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());
    addTearDown(() => tester.view.resetDevicePixelRatio());

    final mockAppState = MockAppState();
    mockAppState.setMockData([
      Ingredient(name: 'Eggs'),
      Ingredient(name: 'Tomato'),
    ], false);

    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider<AppState>.value(
          value: mockAppState,
          child: const IngredientDetectionPage(),
        ),
      ),
    );

    await tester.pump(); // Handle post frame callback

    // Verify initial state
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Tomato'), findsOneWidget);

    // Find and tap the remove button for 'Eggs'
    final removeButtons = find.byIcon(Icons.remove_circle_outline);
    await tester.tap(removeButtons.first);
    await tester.pumpAndSettle(); // Wait for SnackBar animation

    // Verify ingredient is removed from UI
    expect(find.text('Eggs'), findsNothing);
    expect(find.text('Tomato'), findsOneWidget);

    // Verify SnackBar is shown
    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.text('Removed Eggs'), findsOneWidget);
    expect(find.text('UNDO'), findsOneWidget);

    // Tap UNDO
    await tester.tap(find.text('UNDO'), warnIfMissed: false);
    await tester.pumpAndSettle();

    // Verify ingredient is restored
    expect(find.text('Eggs'), findsOneWidget);
    expect(find.text('Tomato'), findsOneWidget);
  });

  testWidgets('Icon buttons have tooltips', (WidgetTester tester) async {
    final mockAppState = MockAppState();
    mockAppState.setMockData([
      Ingredient(name: 'Eggs'),
    ], false);

    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider<AppState>.value(
          value: mockAppState,
          child: const IngredientDetectionPage(),
        ),
      ),
    );

    await tester.pump();

    expect(find.byTooltip('Edit ingredient'), findsOneWidget);
    expect(find.byTooltip('Remove ingredient'), findsOneWidget);
  });
}
