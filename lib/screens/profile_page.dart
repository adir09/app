import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final user = appState.userProfile;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: AppTheme.primaryColor,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 16),
            Text(user?.name ?? 'User Name', style: Theme.of(context).textTheme.headlineMedium),
            Text(user?.email ?? 'email@example.com', style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: user?.isPremium == true ? AppTheme.accentColor : Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                user?.isPremium == true ? 'PRO PLAN' : 'FREE PLAN',
                style: TextStyle(
                  color: user?.isPremium == true ? Colors.white : Colors.black54,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(height: 32),
            if (user?.isPremium == false)
              Card(
                color: AppTheme.primaryColor.withOpacity(0.1),
                child: ListTile(
                  title: const Text('Upgrade to Pro', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
                  subtitle: const Text('Unlimited scans and personalized goals.'),
                  trailing: const Icon(Icons.chevron_right, color: AppTheme.primaryColor),
                  onTap: () => Navigator.pushNamed(context, '/paywall'),
                ),
              ),
            const SizedBox(height: 24),
            _profileSection(context, 'Food Preferences', Icons.favorite_border),
            _profileSection(context, 'Foods to Avoid', Icons.block_outlined),
            _profileSection(context, 'Cooking Skill', Icons.restaurant),
            _profileSection(context, 'Goals', Icons.track_changes),
            _profileSection(context, 'Nutrition Targets', Icons.monitor_weight_outlined),
            _profileSection(context, 'Kitchen Equipment', Icons.kitchen),
            _profileSection(context, 'Saved Meals', Icons.bookmark_border, route: '/saved_meals'),
            _profileSection(context, 'Shopping Reminders', Icons.notifications_none, route: '/grocery_reminder'),
            const SizedBox(height: 24),
            TextButton(
              onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/welcome', (route) => false),
              child: const Text('Log Out', style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _profileSection(BuildContext context, String title, IconData icon, {String? route}) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: AppTheme.primaryColor),
          title: Text(title),
          trailing: const Icon(Icons.chevron_right, size: 16),
          onTap: () {
            if (route != null) Navigator.pushNamed(context, route);
          },
        ),
        const Divider(height: 1),
      ],
    );
  }
}
