import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';

class SavedMealsPage extends StatelessWidget {
  const SavedMealsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final savedMeals = appState.savedMeals;

    return Scaffold(
      appBar: AppBar(title: const Text('Saved Meals')),
      body: savedMeals.isEmpty
          ? _buildEmptyState(context)
          : ListView.builder(
              padding: const EdgeInsets.all(24),
              itemCount: savedMeals.length,
              itemBuilder: (context, index) {
                final meal = savedMeals[index].mealData;
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(meal.imageUrl, width: 80, height: 80, fit: BoxFit.cover),
                    ),
                    title: Text(meal.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${meal.prepTime} • ${meal.difficulty}'),
                        const SizedBox(height: 4),
                        Wrap(
                          spacing: 4,
                          children: meal.tags.map((tag) => Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppTheme.primaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(tag, style: const TextStyle(fontSize: 10, color: AppTheme.primaryColor)),
                          )).toList(),
                        ),
                      ],
                    ),
                    onTap: () => Navigator.pushNamed(context, '/recipe_detail', arguments: meal),
                  ),
                );
              },
            ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.bookmark_border, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 24),
          Text('No saved meals yet', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.grey)),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/home'),
            child: const Text('Explore Meals'),
          ),
        ],
      ),
    );
  }
}
