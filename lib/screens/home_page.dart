import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final user = appState.userProfile;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'What should we cook today?',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 4),
                        const Text('Scan your fridge or choose a quick mode.'),
                      ],
                    ),
                    IconButton(
                      tooltip: 'View profile',
                      icon: const Icon(Icons.person_outline, size: 30),
                      onPressed: () => Navigator.pushNamed(context, '/profile'),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                _buildMainCTA(context),
                const SizedBox(height: 24),
                _buildQuickActions(context),
                const SizedBox(height: 32),
                _buildQuickModes(context),
                const SizedBox(height: 32),
                _buildSmartReminder(context),
                const SizedBox(height: 32),
                _buildRecentlyCooked(context, appState),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMainCTA(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.primaryColor.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          const Icon(Icons.camera_alt, size: 48, color: AppTheme.primaryColor),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/scan'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              minimumSize: const Size(200, 56),
            ),
            child: const Text('Scan Fridge'),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _actionButton(context, Icons.add, 'Add Manual', '/confirm_ingredients'),
        _actionButton(context, Icons.bookmark_border, 'Saved Meals', '/saved_meals'),
        _actionButton(context, Icons.shopping_cart_outlined, 'Shopping', '/shopping_list'),
      ],
    );
  }

  Widget _actionButton(BuildContext context, IconData icon, String label, String route) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
            ),
            child: Icon(icon, color: AppTheme.primaryColor),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildQuickModes(BuildContext context) {
    final modes = ['5 Minutes', '10 Minutes', 'High Protein', 'No Shopping', 'Use Leftovers', 'No Energy', 'Family Meal', 'Low Calorie'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Quick Modes', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: modes.length,
            itemBuilder: (context, index) {
              return Container(
                width: 120,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: AppTheme.accentColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    modes[index],
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSmartReminder(BuildContext context) {
    return Card(
      color: Colors.orange[50],
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            const Icon(Icons.lightbulb_outline, color: AppTheme.accentColor),
            const SizedBox(width: 16),
            const Expanded(
              child: Text(
                'You often cook high-protein meals. Add eggs and cottage cheese to unlock more quick meals.',
                style: TextStyle(fontSize: 13),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/shopping_list'),
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentlyCooked(BuildContext context, AppState appState) {
    if (appState.savedMeals.isEmpty) return const SizedBox();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Recently Cooked', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        ...appState.savedMeals.take(2).map((sm) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(sm.mealData.imageUrl, width: 60, height: 60, fit: BoxFit.cover),
                ),
                title: Text(sm.mealData.name),
                subtitle: Text('${sm.mealData.prepTime} • ${sm.mealData.difficulty}'),
                onTap: () => Navigator.pushNamed(context, '/recipe_detail', arguments: sm.mealData),
              ),
            )),
      ],
    );
  }
}
