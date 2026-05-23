import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/app_models.dart';

class CookingModePage extends StatefulWidget {
  const CookingModePage({super.key});

  @override
  State<CookingModePage> createState() => _CookingModePageState();
}

class _CookingModePageState extends State<CookingModePage> {
  int _currentStepIndex = 0;
  late MealRecommendation _meal;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _meal = ModalRoute.of(context)!.settings.arguments as MealRecommendation;
  }

  @override
  Widget build(BuildContext context) {
    final step = _meal.steps[_currentStepIndex];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Step ${_currentStepIndex + 1} of ${_meal.steps.length}'),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
            tooltip: 'Close Cooking Mode',
          ),
        ],
      ),
      body: Column(
        children: [
          LinearProgressIndicator(
            value: (_currentStepIndex + 1) / _meal.steps.length,
            backgroundColor: Colors.grey[200],
            valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(40.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.restaurant_menu, size: 100, color: AppTheme.primaryColor),
                  const SizedBox(height: 48),
                  Text(
                    step.instruction,
                    style: Theme.of(context).textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 48),
                  if (step.timerSeconds != null)
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.timer),
                      label: const Text('Start Timer'),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[800]),
                    ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              children: [
                if (_currentStepIndex > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => setState(() => _currentStepIndex--),
                      child: const Text('Previous'),
                    ),
                  ),
                if (_currentStepIndex > 0) const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (_currentStepIndex < _meal.steps.length - 1) {
                        setState(() => _currentStepIndex++);
                      } else {
                        Navigator.pushNamed(context, '/meal_feedback', arguments: _meal);
                      }
                    },
                    child: Text(_currentStepIndex == _meal.steps.length - 1 ? 'Finish' : 'Next'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
