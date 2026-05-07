import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';
import '../models/app_models.dart';

class MealFeedbackPage extends StatefulWidget {
  const MealFeedbackPage({super.key});

  @override
  State<MealFeedbackPage> createState() => _MealFeedbackPageState();
}

class _MealFeedbackPageState extends State<MealFeedbackPage> {
  String? _rating;
  String? _difficulty;
  bool _saveForNextTime = true;

  @override
  Widget build(BuildContext context) {
    final meal = ModalRoute.of(context)!.settings.arguments as MealRecommendation;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              const Icon(Icons.check_circle, size: 80, color: AppTheme.primaryColor),
              const SizedBox(height: 24),
              Text('Yum!', style: Theme.of(context).textTheme.displayLarge),
              const SizedBox(height: 8),
              Text('How was your ${meal.name}?', style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 40),
              Text('Did you like this meal?', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              _optionRow(['Loved it', 'It was okay', 'Did not like it'], _rating, (val) => setState(() => _rating = val)),
              const SizedBox(height: 32),
              Text('How hard was it?', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              _optionRow(['Easy', 'Medium', 'Hard'], _difficulty, (val) => setState(() => _difficulty = val)),
              const SizedBox(height: 32),
              SwitchListTile(
                title: const Text('Save for next time?'),
                value: _saveForNextTime,
                onChanged: (val) => setState(() => _saveForNextTime = val),
                activeColor: AppTheme.primaryColor,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    final appState = Provider.of<AppState>(context, listen: false);
                    appState.addMealHistory(meal, _rating ?? 'Unknown', _difficulty ?? 'Unknown');
                    if (_saveForNextTime) {
                      appState.saveMeal(meal);
                    }
                    Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
                  },
                  child: const Text('Done'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _optionRow(List<String> options, String? current, Function(String) onSelect) {
    return Wrap(
      spacing: 8,
      children: options.map((opt) {
        final isSelected = opt == current;
        return ChoiceChip(
          label: Text(opt),
          selected: isSelected,
          onSelected: (_) => onSelect(opt),
          selectedColor: AppTheme.primaryColor.withOpacity(0.2),
          checkmarkColor: AppTheme.primaryColor,
        );
      }).toList(),
    );
  }
}
