import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'providers/app_state.dart';
import 'screens/welcome_splash.dart';
import 'screens/login_page.dart';
import 'screens/onboarding_page.dart';
import 'screens/home_page.dart';
import 'screens/scan_page.dart';
import 'screens/ingredient_detection_page.dart';
import 'screens/meal_mode_page.dart';
import 'screens/meal_recommendations_page.dart';
import 'screens/recipe_detail_page.dart';
import 'screens/cooking_mode_page.dart';
import 'screens/meal_feedback_page.dart';
import 'screens/saved_meals_page.dart';
import 'screens/shopping_list_page.dart';
import 'screens/grocery_reminder_page.dart';
import 'screens/profile_page.dart';
import 'screens/paywall_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => AppState(),
      child: const FridgyAIApp(),
    ),
  );
}

class FridgyAIApp extends StatelessWidget {
  const FridgyAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FridgyAI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/welcome',
      routes: {
        '/welcome': (context) => const WelcomeSplash(),
        '/login': (context) => const LoginPage(),
        '/onboarding': (context) => const OnboardingPage(),
        '/home': (context) => const HomePage(),
        '/scan': (context) => const ScanPage(),
        '/ingredient_detection': (context) => const IngredientDetectionPage(),
        '/meal_mode': (context) => const MealModePage(),
        '/meal_recommendations': (context) => const MealRecommendationsPage(),
        '/recipe_detail': (context) => const RecipeDetailPage(),
        '/cooking_mode': (context) => const CookingModePage(),
        '/meal_feedback': (context) => const MealFeedbackPage(),
        '/saved_meals': (context) => const SavedMealsPage(),
        '/shopping_list': (context) => const ShoppingListPage(),
        '/grocery_reminder': (context) => const GroceryReminderPage(),
        '/profile': (context) => const ProfilePage(),
        '/paywall': (context) => const PaywallPage(),
        '/confirm_ingredients': (context) => const IngredientDetectionPage(), // Reusing detection page for manual entry placeholder
      },
    );
  }
}
