import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  int _currentStep = 0;
  final int _totalSteps = 8;

  // Selections
  final List<String> _selectedFoodTypes = [];
  final List<String> _selectedAvoid = [];
  String _cookingSkill = 'Beginner';
  String _timePreference = '20 minutes';
  String _mainGoal = 'Eat healthier';
  bool _trackNutrition = false;
  final List<String> _selectedEquipment = [];
  String _householdSize = 'Just me';

  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      setState(() => _currentStep++);
    } else {
      _finishOnboarding();
    }
  }

  void _finishOnboarding() {
    final appState = Provider.of<AppState>(context, listen: false);
    final profile = appState.userProfile?.copyWith(
      onboardingCompleted: true,
      likedFoodTypes: _selectedFoodTypes,
      dietaryRestrictions: _selectedAvoid,
      cookingSkill: _cookingSkill,
      preferredPrepTime: _timePreference,
      selectedGoals: [_mainGoal],
      kitchenEquipment: _selectedEquipment,
      householdSize: _householdSize,
    );
    if (profile != null) {
      appState.updateOnboarding(profile);
    }
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Setup Profile (${_currentStep + 1}/$_totalSteps)'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: (_currentStep + 1) / _totalSteps,
            backgroundColor: Colors.grey[200],
            valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Expanded(child: _buildStepContent()),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _nextStep,
                child: Text(_currentStep == _totalSteps - 1 ? 'Finish Setup' : 'Next'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildMultiSelectStep(
          'What kind of food do you like?',
          [
            'Simple home food', 'Healthy food', 'High protein', 'Italian', 'Asian',
            'Mexican', 'Mediterranean', 'Vegetarian', 'Dairy meals', 'Meat meals', 'Quick snacks'
          ],
          _selectedFoodTypes,
        );
      case 1:
        return _buildMultiSelectStep(
          'What should we avoid?',
          ['Eggs', 'Tuna', 'Dairy', 'Meat', 'Fish', 'Gluten', 'Spicy food', 'Onions', 'Tomatoes', 'Mushrooms'],
          _selectedAvoid,
        );
      case 2:
        return _buildSingleSelectStep(
          'How good are you at cooking?',
          ['I barely cook', 'Beginner', 'Basic', 'Good', 'Advanced'],
          _cookingSkill,
          (val) => setState(() => _cookingSkill = val),
        );
      case 3:
        return _buildSingleSelectStep(
          'How much time do you usually have?',
          ['5 minutes', '10 minutes', '20 minutes', '30+ minutes'],
          _timePreference,
          (val) => setState(() => _timePreference = val),
        );
      case 4:
        return _buildSingleSelectStep(
          'What is your main goal?',
          ['Just eat something', 'Eat healthier', 'Save money', 'Reduce food waste', 'Eat more protein', 'Lose weight', 'Gain muscle', 'Cook for family'],
          _mainGoal,
          (val) => setState(() => _mainGoal = val),
        );
      case 5:
        return _buildNutritionStep();
      case 6:
        return _buildMultiSelectStep(
          'What kitchen equipment do you have?',
          ['Pan', 'Pot', 'Microwave', 'Oven', 'Toaster', 'Air fryer', 'Blender', 'Grill'],
          _selectedEquipment,
        );
      case 7:
        return _buildSingleSelectStep(
          'How many people do you usually cook for?',
          ['Just me', '2 people', '3–4 people', 'Family'],
          _householdSize,
          (val) => setState(() => _householdSize = val),
        );
      default:
        return const SizedBox();
    }
  }

  Widget _buildMultiSelectStep(String question, List<String> options, List<String> selection) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(question, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 24),
        Expanded(
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: options.map((option) {
              final isSelected = selection.contains(option);
              return FilterChip(
                label: Text(option),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    if (selected) {
                      selection.add(option);
                    } else {
                      selection.remove(option);
                    }
                  });
                },
                selectedColor: AppTheme.primaryColor.withOpacity(0.2),
                checkmarkColor: AppTheme.primaryColor,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildSingleSelectStep(String question, List<String> options, String currentSelection, Function(String) onSelect) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(question, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 24),
        Expanded(
          child: ListView.builder(
            itemCount: options.length,
            itemBuilder: (context, index) {
              final option = options[index];
              return RadioListTile<String>(
                title: Text(option),
                value: option,
                groupValue: currentSelection,
                onChanged: (val) {
                  if (val != null) onSelect(val);
                },
                activeColor: AppTheme.primaryColor,
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildNutritionStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Do you want to track nutrition?', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 24),
        SwitchListTile(
          title: const Text('Track Calories & Protein'),
          value: _trackNutrition,
          onChanged: (val) => setState(() => _trackNutrition = val),
          activeColor: AppTheme.primaryColor,
        ),
        if (_trackNutrition) ...[
          const SizedBox(height: 16),
          TextField(
            decoration: const InputDecoration(labelText: 'Daily Calorie Goal'),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: const InputDecoration(labelText: 'Daily Protein Goal (g)'),
            keyboardType: TextInputType.number,
          ),
        ],
      ],
    );
  }
}
