import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';
import '../models/app_models.dart';

class RecipeDetailPage extends StatelessWidget {
  const RecipeDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final meal = ModalRoute.of(context)!.settings.arguments as MealRecommendation;
    final appState = Provider.of<AppState>(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(meal.imageUrl, fit: BoxFit.cover),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(meal.name, style: Theme.of(context).textTheme.displayLarge),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _recipeInfo(Icons.timer_outlined, 'Time', meal.prepTime),
                      _recipeInfo(Icons.bar_chart, 'Difficulty', meal.difficulty),
                      _recipeInfo(Icons.local_fire_department_outlined, 'Calories', '${meal.estimatedCalories}'),
                      _recipeInfo(Icons.fitness_center, 'Protein', '${meal.estimatedProtein}g'),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Text('Why this fits you', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(meal.reasonWhyFits),
                  const SizedBox(height: 32),
                  Text('Ingredients', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 16),
                  ...meal.ingredientsUsed.map((ing) => _ingredientTile(ing, true)),
                  if (meal.missingIngredients.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Text('Missing Ingredients', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.orange)),
                    const SizedBox(height: 8),
                    ...meal.missingIngredients.map((ing) => _ingredientTile(ing, false)),
                  ],
                  const SizedBox(height: 32),
                  Text('Instructions', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 16),
                  ...meal.steps.map((step) => _stepTile(step)),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pushNamed(context, '/cooking_mode', arguments: meal),
                      child: const Text('Start Cooking Mode'),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => appState.saveMeal(meal),
                          child: const Text('Save Meal'),
                        ),
                      ),
                      if (meal.missingIngredients.isNotEmpty) ...[
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {},
                            child: const Text('Add Missing'),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _recipeInfo(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: AppTheme.primaryColor),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _ingredientTile(String name, bool have) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Icon(have ? Icons.check_circle : Icons.radio_button_unchecked, color: have ? AppTheme.primaryColor : Colors.orange),
          const SizedBox(width: 12),
          Text(name),
          const Spacer(),
          Text(have ? 'In fridge' : 'Missing', style: TextStyle(fontSize: 12, color: have ? Colors.grey : Colors.orange)),
        ],
      ),
    );
  }

  Widget _stepTile(RecipeStep step) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 12,
            backgroundColor: AppTheme.primaryColor,
            child: Text('${step.stepNumber}', style: const TextStyle(color: Colors.white, fontSize: 12)),
          ),
          const SizedBox(width: 16),
          Expanded(child: Text(step.instruction)),
        ],
      ),
    );
  }
}
