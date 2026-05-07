import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';

class ShoppingListPage extends StatelessWidget {
  const ShoppingListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final items = appState.shoppingList;

    return Scaffold(
      appBar: AppBar(title: const Text('Smart Shopping List')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Smart Shopping List', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            const Text('Buy ingredients that unlock more meals.'),
            const SizedBox(height: 24),
            Expanded(
              child: items.isEmpty
                  ? _buildEmptyState(context)
                  : ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: CheckboxListTile(
                            value: item.isBought,
                            onChanged: (_) => appState.toggleShoppingItem(item.itemId),
                            title: Text(
                              item.ingredientName,
                              style: TextStyle(
                                decoration: item.isBought ? TextDecoration.lineThrough : null,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.reason, style: const TextStyle(fontSize: 12)),
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.orange[50],
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(item.priority, style: const TextStyle(fontSize: 10, color: Colors.orange, fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ),
                            activeColor: AppTheme.primaryColor,
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/grocery_reminder'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[800]),
                    child: const Text('Create Reminder'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text('Add Manually'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 24),
          const Text('Your shopping list is empty', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
