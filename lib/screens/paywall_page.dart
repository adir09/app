import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PaywallPage extends StatelessWidget {
  const PaywallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          tooltip: 'Close',
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Icon(Icons.star, size: 80, color: AppTheme.accentColor),
            const SizedBox(height: 24),
            Text('Unlock FridgyAI Pro', style: Theme.of(context).textTheme.displayLarge, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            const Text(
              'Get unlimited scans, smarter meals, nutrition goals, and grocery reminders.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 40),
            _buildPlanComparison(),
            const SizedBox(height: 40),
            _buildPriceOption('Monthly', '\$5.99/month', false),
            const SizedBox(height: 12),
            _buildPriceOption('Yearly', '\$49.99/year', true),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Start Pro'),
              ),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Continue Free', style: TextStyle(color: Colors.grey)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlanComparison() {
    return Column(
      children: [
        _featureRow('Fridge scans', '5 / mo', 'Unlimited'),
        _featureRow('Meal recommendations', 'Basic', 'Personalized'),
        _featureRow('Nutrition tracking', '❌', '✅'),
        _featureRow('Grocery reminders', '❌', '✅'),
        _featureRow('Food waste mode', '❌', '✅'),
      ],
    );
  }

  Widget _featureRow(String feature, String free, String pro) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Expanded(child: Text(feature, style: const TextStyle(fontWeight: FontWeight.w600))),
          SizedBox(width: 60, child: Text(free, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, color: Colors.grey))),
          SizedBox(width: 80, child: Text(pro, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryColor))),
        ],
      ),
    );
  }

  Widget _buildPriceOption(String title, String price, bool isBestValue) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isBestValue ? AppTheme.primaryColor : Colors.grey[300]!, width: isBestValue ? 2 : 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              if (isBestValue)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(color: AppTheme.primaryColor, borderRadius: BorderRadius.circular(4)),
                  child: const Text('BEST VALUE', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
          Text(price, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        ],
      ),
    );
  }
}
