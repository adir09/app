import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';

class MealModePage extends StatefulWidget {
  const MealModePage({super.key});

  @override
  State<MealModePage> createState() => _MealModePageState();
}

class _MealModePageState extends State<MealModePage> {
  final List<String> _selectedModes = [];

  final List<Map<String, dynamic>> _modes = [
    {'name': '5 minutes', 'icon': Icons.timer_outlined},
    {'name': '10 minutes', 'icon': Icons.timer_outlined},
    {'name': '20 minutes', 'icon': Icons.timer_outlined},
    {'name': 'High protein', 'icon': Icons.fitness_center},
    {'name': 'Low calorie', 'icon': Icons.monitor_weight_outlined},
    {'name': 'Cheap meal', 'icon': Icons.savings_outlined},
    {'name': 'No shopping needed', 'icon': Icons.shopping_basket_outlined},
    {'name': 'After workout', 'icon': Icons.bolt},
    {'name': 'Before workout', 'icon': Icons.bolt_outlined},
    {'name': 'Family meal', 'icon': Icons.groups_outlined},
    {'name': 'Use leftovers', 'icon': Icons.recycling},
    {'name': 'I have no energy to cook', 'icon': Icons.bed_outlined},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('What do you want?')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'What do you want right now?',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            const Text('Select one or more modes to personalize your meals.'),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 2,
                ),
                itemCount: _modes.length,
                itemBuilder: (context, index) {
                  final mode = _modes[index];
                  final isSelected = _selectedModes.contains(mode['name']);
                  return InkWell(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          _selectedModes.remove(mode['name']);
                        } else {
                          _selectedModes.add(mode['name']);
                        }
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSelected ? AppTheme.primaryColor : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: isSelected ? AppTheme.primaryColor : Colors.grey[300]!),
                      ),
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        children: [
                          Icon(mode['icon'], color: isSelected ? Colors.white : AppTheme.primaryColor),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              mode['name'],
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.black87,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final appState = Provider.of<AppState>(context, listen: false);
                  appState.generateMockRecommendations();
                  Navigator.pushNamed(context, '/meal_recommendations');
                },
                child: const Text('Find Meals'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
