import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';
import '../models/app_models.dart';

class MealRecommendationsPage extends StatelessWidget {
  const MealRecommendationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final meals = appState.mealRecommendations;

    return Scaffold(
      appBar: AppBar(title: const Text('Recommended Meals')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Best meals for you right now',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            const Text('Based on your ingredients, preferences, time, and goals.'),
            const SizedBox(height: 24),
            Expanded(
              child: ListView.builder(
                itemCount: meals.length,
                itemBuilder: (context, index) {
                  final meal = meals[index];
                  return _buildMealCard(context, meal, appState);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMealCard(BuildContext context, MealRecommendation meal, AppState appState) {
    return Card(
      margin: const EdgeInsets.only(bottom: 24),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(meal.imageUrl, height: 200, width: double.infinity, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(meal.name, style: Theme.of(context).textTheme.titleLarge),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: meal.missingIngredients.isEmpty ? Colors.green[50] : Colors.orange[50],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        meal.missingIngredients.isEmpty ? 'All Ingredients' : 'Missing ${meal.missingIngredients.length}',
                        style: TextStyle(
                          color: meal.missingIngredients.isEmpty ? Colors.green : Colors.orange,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _infoTag(Icons.timer_outlined, meal.prepTime),
                    const SizedBox(width: 12),
                    _infoTag(Icons.bar_chart, meal.difficulty),
                    const SizedBox(width: 12),
                    _infoTag(Icons.local_fire_department_outlined, '${meal.estimatedCalories} kcal'),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  meal.reasonWhyFits,
                  style: const TextStyle(fontStyle: FontStyle.italic, color: Colors.grey),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.pushNamed(context, '/recipe_detail', arguments: meal),
                        child: const Text('Start Cooking'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    IconButton(
                      icon: const Icon(Icons.bookmark_border),
                      tooltip: 'Save Meal',
                      onPressed: () {
                        appState.saveMeal(meal);
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Meal saved!')));
                      },
                    ),
                  ],
                ),
                if (meal.missingIngredients.isNotEmpty)
                  TextButton(
                    onPressed: () {
                      for (var item in meal.missingIngredients) {
                        appState.addToShoppingList(item, 'Needed for ${meal.name}');
                      }
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added missing ingredients to list!')));
                    },
                    child: const Text('Add missing ingredients to list'),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoTag(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
}
