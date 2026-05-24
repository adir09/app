import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/home_page.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/screens/meal_recommendations_page.dart';
import 'package:fridgy_ai/models/app_models.dart';

class MockAppState extends AppState {
  bool _mockLoading = false;
  List<Ingredient> _mockIngredients = [];
  List<MealRecommendation> _mockMeals = [];

  @override
  bool get isLoading => _mockLoading;

  @override
  List<Ingredient> get detectedIngredients => _mockIngredients;

  @override
  List<MealRecommendation> get mealRecommendations => _mockMeals;

  @override
  List<SavedMeal> get savedMeals => [];

  void setMockLoading(bool value) {
    _mockLoading = value;
    notifyListeners();
  }

  void setMockIngredients(List<Ingredient> value) {
    _mockIngredients = value;
    notifyListeners();
  }

  void setMockMeals(List<MealRecommendation> value) {
    _mockMeals = value;
    notifyListeners();
  }

  @override
  void startIngredientDetection() {
    // Do nothing in mock
  }
}

void main() {
  testWidgets('Home page has profile tooltip', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;

    final appState = MockAppState();
    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: const MaterialApp(home: HomePage()),
      ),
    );

    final profileButton = find.byTooltip('Profile');
    expect(profileButton, findsOneWidget);

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  testWidgets('Ingredient detection page has tooltips and undo works', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;

    final appState = MockAppState();
    appState.setMockLoading(false);
    appState.setMockIngredients([Ingredient(name: 'Eggs'), Ingredient(name: 'Milk')]);

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: const MaterialApp(
          home: Scaffold(
            body: IngredientDetectionPage(),
          ),
        ),
      ),
    );

    await tester.pump();
    await tester.pump();

    expect(find.text('Confirm Ingredients'), findsWidgets);

    expect(find.byTooltip('Edit ingredient'), findsAtLeastNWidgets(1));
    expect(find.byTooltip('Remove ingredient'), findsAtLeastNWidgets(1));

    expect(find.textContaining('Eggs'), findsAtLeastNWidgets(1));

    final removeButtons = find.byTooltip('Remove ingredient');
    await tester.tap(removeButtons.first, warnIfMissed: false);
    await tester.pump(); // Start remove animation

    expect(find.text('Eggs'), findsNothing);
    expect(find.textContaining('Removed'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    await tester.tap(find.text('Undo'), warnIfMissed: false);
    await tester.pumpAndSettle(); // Settle undo animation

    expect(find.textContaining('Eggs'), findsAtLeastNWidgets(1));

    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  testWidgets('Meal recommendations page has save tooltip', (WidgetTester tester) async {
    final appState = MockAppState();
    appState.setMockMeals([
      MealRecommendation(
        mealId: 'm1',
        name: 'Mock Meal',
        description: 'Desc',
        imageUrl: 'https://mock.com/image.png',
        prepTime: '10 min',
        difficulty: 'Easy',
        estimatedCalories: 100,
        estimatedProtein: 10,
        ingredientsUsed: ['Eggs'],
        missingIngredients: [],
        reasonWhyFits: 'Fits',
        steps: [],
        tags: [],
      ),
    ]);

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: const MaterialApp(
          home: Scaffold(body: MealRecommendationsPage()),
        ),
      ),
    );

    await tester.pump();

    expect(find.byTooltip('Save meal'), findsAtLeastNWidgets(1));
  });
}
