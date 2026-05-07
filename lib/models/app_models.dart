import 'package:flutter/foundation.dart';

class UserProfile {
  final String uid;
  final String name;
  final String email;
  final bool isPremium;
  final int freeScansUsed;
  final int freeScanLimit;
  final bool onboardingCompleted;
  final List<String> likedFoodTypes;
  final List<String> dislikedIngredients;
  final List<String> dietaryRestrictions;
  final String cookingSkill;
  final String preferredPrepTime;
  final List<String> selectedGoals;
  final int? dailyCalorieGoal;
  final int? dailyProteinGoal;
  final List<String> kitchenEquipment;
  final String householdSize;

  UserProfile({
    required this.uid,
    required this.name,
    required this.email,
    this.isPremium = false,
    this.freeScansUsed = 0,
    this.freeScanLimit = 5,
    this.onboardingCompleted = false,
    this.likedFoodTypes = const [],
    this.dislikedIngredients = const [],
    this.dietaryRestrictions = const [],
    this.cookingSkill = '',
    this.preferredPrepTime = '',
    this.selectedGoals = const [],
    this.dailyCalorieGoal,
    this.dailyProteinGoal,
    this.kitchenEquipment = const [],
    this.householdSize = '',
  });

  UserProfile copyWith({
    String? name,
    String? email,
    bool? isPremium,
    int? freeScansUsed,
    bool? onboardingCompleted,
    List<String>? likedFoodTypes,
    List<String>? dislikedIngredients,
    List<String>? dietaryRestrictions,
    String? cookingSkill,
    String? preferredPrepTime,
    List<String>? selectedGoals,
    int? dailyCalorieGoal,
    int? dailyProteinGoal,
    List<String>? kitchenEquipment,
    String? householdSize,
  }) {
    return UserProfile(
      uid: this.uid,
      name: name ?? this.name,
      email: email ?? this.email,
      isPremium: isPremium ?? this.isPremium,
      freeScansUsed: freeScansUsed ?? this.freeScansUsed,
      freeScanLimit: this.freeScanLimit,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      likedFoodTypes: likedFoodTypes ?? this.likedFoodTypes,
      dislikedIngredients: dislikedIngredients ?? this.dislikedIngredients,
      dietaryRestrictions: dietaryRestrictions ?? this.dietaryRestrictions,
      cookingSkill: cookingSkill ?? this.cookingSkill,
      preferredPrepTime: preferredPrepTime ?? this.preferredPrepTime,
      selectedGoals: selectedGoals ?? this.selectedGoals,
      dailyCalorieGoal: dailyCalorieGoal ?? this.dailyCalorieGoal,
      dailyProteinGoal: dailyProteinGoal ?? this.dailyProteinGoal,
      kitchenEquipment: kitchenEquipment ?? this.kitchenEquipment,
      householdSize: householdSize ?? this.householdSize,
    );
  }
}

class Scan {
  final String scanId;
  final String userId;
  final List<String> imageUrls;
  final List<Ingredient> detectedIngredients;
  final List<Ingredient> confirmedIngredients;
  final DateTime createdAt;

  Scan({
    required this.scanId,
    required this.userId,
    required this.imageUrls,
    this.detectedIngredients = const [],
    this.confirmedIngredients = const [],
    required this.createdAt,
  });
}

class Ingredient {
  final String name;
  final String? quantity;
  final String? category;
  final String? source;
  final DateTime? lastSeenAt;

  Ingredient({
    required this.name,
    this.quantity,
    this.category,
    this.source,
    this.lastSeenAt,
  });

  Ingredient copyWith({String? quantity}) {
    return Ingredient(
      name: this.name,
      quantity: quantity ?? this.quantity,
      category: this.category,
      source: this.source,
      lastSeenAt: this.lastSeenAt,
    );
  }
}

class MealRecommendation {
  final String mealId;
  final String name;
  final String description;
  final String imageUrl;
  final String prepTime;
  final String difficulty;
  final int estimatedCalories;
  final int estimatedProtein;
  final List<String> ingredientsUsed;
  final List<String> missingIngredients;
  final String reasonWhyFits;
  final List<RecipeStep> steps;
  final List<String> tags;

  MealRecommendation({
    required this.mealId,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.prepTime,
    required this.difficulty,
    required this.estimatedCalories,
    required this.estimatedProtein,
    required this.ingredientsUsed,
    required this.missingIngredients,
    required this.reasonWhyFits,
    required this.steps,
    this.tags = const [],
  });
}

class RecipeStep {
  final int stepNumber;
  final String title;
  final String instruction;
  final String imageUrl;
  final int? timerSeconds;

  RecipeStep({
    required this.stepNumber,
    required this.title,
    required this.instruction,
    required this.imageUrl,
    this.timerSeconds,
  });
}

class SavedMeal {
  final String savedMealId;
  final String userId;
  final MealRecommendation mealData;
  final DateTime savedAt;

  SavedMeal({
    required this.savedMealId,
    required this.userId,
    required this.mealData,
    required this.savedAt,
  });
}

class MealHistory {
  final String historyId;
  final String userId;
  final MealRecommendation mealData;
  final String rating; // Loved it, It was okay, Did not like it
  final String difficultyFeedback; // Easy, Medium, Hard
  final DateTime cookedAt;

  MealHistory({
    required this.historyId,
    required this.userId,
    required this.mealData,
    required this.rating,
    required this.difficultyFeedback,
    required this.cookedAt,
  });
}

class ShoppingItem {
  final String itemId;
  final String userId;
  final String ingredientName;
  final String reason;
  final String priority;
  final bool isBought;
  final DateTime createdAt;

  ShoppingItem({
    required this.itemId,
    required this.userId,
    required this.ingredientName,
    required this.reason,
    required this.priority,
    this.isBought = false,
    required this.createdAt,
  });

  ShoppingItem copyWith({bool? isBought}) {
    return ShoppingItem(
      itemId: this.itemId,
      userId: this.userId,
      ingredientName: this.ingredientName,
      reason: this.reason,
      priority: this.priority,
      isBought: isBought ?? this.isBought,
      createdAt: this.createdAt,
    );
  }
}

class GroceryReminder {
  final String reminderId;
  final String userId;
  final String title;
  final String message;
  final String frequency;
  final bool isActive;
  final DateTime createdAt;

  GroceryReminder({
    required this.reminderId,
    required this.userId,
    required this.title,
    required this.message,
    required this.frequency,
    this.isActive = true,
    required this.createdAt,
  });
}
