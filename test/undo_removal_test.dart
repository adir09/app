import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/theme/app_theme.dart';
import 'package:fridgy_ai/models/app_models.dart';

class MockAppState extends AppState {
  bool _mockLoading = false;
  List<Ingredient> _mockIngredients = [];

  @override
  bool get isLoading => _mockLoading;

  @override
  List<Ingredient> get detectedIngredients => _mockIngredients;

  void setLoading(bool loading) {
    _mockLoading = loading;
    notifyListeners();
  }

  void setIngredients(List<Ingredient> ingredients) {
    _mockIngredients = ingredients;
    notifyListeners();
  }

  @override
  void startIngredientDetection() {
    // Do nothing or simulate loading
  }
}

void main() {
  testWidgets('Removing an ingredient and clicking Undo restores it', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());
    addTearDown(() => tester.view.resetDevicePixelRatio());

    final mockAppState = MockAppState();
    mockAppState.setIngredients([
      Ingredient(name: 'Eggs'),
      Ingredient(name: 'Cottage cheese'),
    ]);

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: mockAppState,
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          home: const IngredientDetectionPage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Eggs'), findsOneWidget);

    final removeButton = find.byTooltip('Remove ingredient').first;
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    expect(find.text('Eggs'), findsNothing);
    expect(find.text('Eggs removed'), findsOneWidget);

    final undoAction = find.text('Undo');
    expect(undoAction, findsOneWidget);

    await tester.tap(undoAction);
    await tester.pumpAndSettle();

    expect(find.text('Eggs'), findsOneWidget);
  });
}
