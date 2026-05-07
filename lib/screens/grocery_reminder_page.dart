import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class GroceryReminderPage extends StatelessWidget {
  const GroceryReminderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Grocery Reminders')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Grocery Reminders', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 24),
            _reminderOption(context, 'Every Sunday', 'Plan for the week ahead.'),
            _reminderOption(context, 'Twice a week', 'Keep your ingredients fresh.'),
            _reminderOption(context, 'Before workout days', 'Stock up on protein.'),
            _reminderOption(context, 'Custom', 'Set your own schedule.'),
            const SizedBox(height: 32),
            const Card(
              color: Colors.orange,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Smart Suggestion', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text(
                      'You often cook high-protein meals. Buy eggs, cottage cheese, and tortillas to unlock quick meals this week.',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Save Reminder'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _reminderOption(BuildContext context, String title, String subtitle) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: RadioListTile<String>(
        value: title,
        groupValue: 'Every Sunday', // Mock selection
        onChanged: (val) {},
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        activeColor: AppTheme.primaryColor,
      ),
    );
  }
}
