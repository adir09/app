import 'package:flutter/material.dart';
import '../models/app_models.dart';

class AppState extends ChangeNotifier {
  UserProfile? _userProfile;
  UserProfile? get userProfile => _userProfile;

  List<Ingredient> _detectedIngredients = [];
  List<Ingredient> get detectedIngredients => _detectedIngredients;

  List<Ingredient> _confirmedIngredients = [];
  List<Ingredient> get confirmedIngredients => _confirmedIngredients;

  List<MealRecommendation> _mealRecommendations = [];
  List<MealRecommendation> get mealRecommendations => _mealRecommendations;

  List<SavedMeal> _savedMeals = [];
  List<SavedMeal> get savedMeals => _savedMeals;

  List<ShoppingItem> _shoppingList = [];
  List<ShoppingItem> get shoppingList => _shoppingList;

  List<GroceryReminder> _groceryReminders = [];
  List<GroceryReminder> get groceryReminders => _groceryReminders;

  List<MealHistory> _mealHistory = [];
  List<MealHistory> get mealHistory => _mealHistory;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  AppState() {
    // Initialize with mock user if needed, or wait for login
    _userProfile = UserProfile(
      uid: 'user123',
      name: 'Demo User',
      email: 'demo@example.com',
    );
    _loadMockData();
  }

  void _loadMockData() {
    _savedMeals = [
      SavedMeal(
        savedMealId: 'sm1',
        userId: 'user123',
        savedAt: DateTime.now(),
        mealData: MealRecommendation(
          mealId: 'm1',
          name: 'Cottage Cheese Omelet',
          description: 'A protein-packed breakfast.',
          imageUrl: 'https://images.unsplash.com/photo-1525351484163-7529414344d8',
          prepTime: '8 min',
          difficulty: 'Easy',
          estimatedCalories: 320,
          estimatedProtein: 35,
          ingredientsUsed: ['Eggs', 'Cottage cheese', 'Tomato'],
          missingIngredients: [],
          reasonWhyFits: 'Fast, high protein, and beginner-friendly.',
          steps: [],
          tags: ['Quick', 'High Protein', 'Easy'],
        ),
      ),
    ];

    _shoppingList = [
      ShoppingItem(
        itemId: 's1',
        userId: 'user123',
        ingredientName: 'Eggs',
        reason: 'Unlocks 6 quick meals.',
        priority: 'High',
        createdAt: DateTime.now(),
      ),
      ShoppingItem(
        itemId: 's2',
        userId: 'user123',
        ingredientName: 'Cottage cheese',
        reason: 'Good for high-protein meals.',
        priority: 'Medium',
        createdAt: DateTime.now(),
      ),
    ];
  }

  void setUserProfile(UserProfile profile) {
    _userProfile = profile;
    notifyListeners();
  }

  void updateOnboarding(UserProfile updatedProfile) {
    _userProfile = updatedProfile;
    notifyListeners();
  }

  void startIngredientDetection() async {
    _detectedIngredients = [];
    _isLoading = true;
    notifyListeners();

    // Simulate AI detection
    await Future.delayed(const Duration(seconds: 2));

    _detectedIngredients = [
      Ingredient(name: 'Eggs'),
      Ingredient(name: 'Cottage cheese'),
      Ingredient(name: 'Tomato'),
      Ingredient(name: 'Cucumber'),
      Ingredient(name: 'Tuna'),
      Ingredient(name: 'Rice'),
      Ingredient(name: 'Cheese'),
      Ingredient(name: 'Milk'),
      Ingredient(name: 'Bread'),
      Ingredient(name: 'Greek yogurt'),
    ];
    _isLoading = false;
    notifyListeners();
  }

  void confirmIngredients(List<Ingredient> ingredients) {
    _confirmedIngredients = ingredients;
    notifyListeners();
  }

  void generateMockRecommendations() {
    _mealRecommendations = [
      MealRecommendation(
        mealId: 'm1',
        name: 'Cottage Cheese Omelet with Vegetables',
        description: 'A delicious and healthy omelet.',
        imageUrl: 'https://images.unsplash.com/photo-1525351484163-7529414344d8',
        prepTime: '8 min',
        difficulty: 'Easy',
        estimatedCalories: 320,
        estimatedProtein: 35,
        ingredientsUsed: ['Eggs', 'Cottage cheese', 'Tomato', 'Cucumber'],
        missingIngredients: [],
        reasonWhyFits: 'Fast, high protein, beginner-friendly, and uses ingredients you already have.',
        steps: [
          RecipeStep(stepNumber: 1, title: 'Prep Veggies', instruction: 'Cut the tomato and cucumber.', imageUrl: ''),
          RecipeStep(stepNumber: 2, title: 'Mix', instruction: 'Mix 2 eggs with cottage cheese.', imageUrl: ''),
          RecipeStep(stepNumber: 3, title: 'Heat', instruction: 'Heat a pan.', imageUrl: ''),
          RecipeStep(stepNumber: 4, title: 'Cook', instruction: 'Cook for 4 minutes.', imageUrl: ''),
          RecipeStep(stepNumber: 5, title: 'Serve', instruction: 'Serve and enjoy.', imageUrl: ''),
        ],
        tags: ['High Protein', 'Quick'],
      ),
      MealRecommendation(
        mealId: 'm2',
        name: 'Tuna Rice Bowl',
        description: 'Quick and filling rice bowl.',
        imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c',
        prepTime: '10 min',
        difficulty: 'Easy',
        estimatedCalories: 430,
        estimatedProtein: 38,
        ingredientsUsed: ['Rice', 'Tuna'],
        missingIngredients: ['Corn'],
        reasonWhyFits: 'A quick high-protein meal using rice and tuna.',
        steps: [],
        tags: ['High Protein', 'Filling'],
      ),
      MealRecommendation(
        mealId: 'm3',
        name: 'Greek Yogurt Bowl',
        description: 'Super fast breakfast or snack.',
        imageUrl: 'https://images.unsplash.com/photo-1488477181946-6428a0291777',
        prepTime: '5 min',
        difficulty: 'Very Easy',
        estimatedCalories: 280,
        estimatedProtein: 25,
        ingredientsUsed: ['Greek yogurt'],
        missingIngredients: [],
        reasonWhyFits: 'Best when you have no energy to cook.',
        steps: [],
        tags: ['Quick', 'No Cook'],
      ),
    ];
    notifyListeners();
  }

  void saveMeal(MealRecommendation meal) {
    if (!_savedMeals.any((sm) => sm.mealData.mealId == meal.mealId)) {
      _savedMeals.add(SavedMeal(
        savedMealId: DateTime.now().toString(),
        userId: _userProfile?.uid ?? 'unknown',
        mealData: meal,
        savedAt: DateTime.now(),
      ));
      notifyListeners();
    }
  }

  void addToShoppingList(String ingredient, String reason) {
    if (!_shoppingList.any((si) => si.ingredientName == ingredient)) {
      _shoppingList.add(ShoppingItem(
        itemId: DateTime.now().toString(),
        userId: _userProfile?.uid ?? 'unknown',
        ingredientName: ingredient,
        reason: reason,
        priority: 'Medium',
        createdAt: DateTime.now(),
      ));
      notifyListeners();
    }
  }

  void toggleShoppingItem(String itemId) {
    final index = _shoppingList.indexWhere((si) => si.itemId == itemId);
    if (index != -1) {
      _shoppingList[index] = _shoppingList[index].copyWith(isBought: !_shoppingList[index].isBought);
      notifyListeners();
    }
  }

  void addGroceryReminder(String title, String message, String frequency) {
    _groceryReminders.add(GroceryReminder(
      reminderId: DateTime.now().toString(),
      userId: _userProfile?.uid ?? 'unknown',
      title: title,
      message: message,
      frequency: frequency,
      createdAt: DateTime.now(),
    ));
    notifyListeners();
  }

  void addMealHistory(MealRecommendation meal, String rating, String difficulty) {
    _mealHistory.add(MealHistory(
      historyId: DateTime.now().toString(),
      userId: _userProfile?.uid ?? 'unknown',
      mealData: meal,
      rating: rating,
      difficultyFeedback: difficulty,
      cookedAt: DateTime.now(),
    ));
    notifyListeners();
  }
}
