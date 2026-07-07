import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';
import '../models/app_models.dart';

class IngredientDetectionPage extends StatefulWidget {
  const IngredientDetectionPage({super.key});

  @override
  State<IngredientDetectionPage> createState() => _IngredientDetectionPageState();
}

class _IngredientDetectionPageState extends State<IngredientDetectionPage> {
  List<Ingredient>? _ingredients;
  bool _wasLoading = false;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          final appState = Provider.of<AppState>(context, listen: false);
          appState.startIngredientDetection();
        }
      });
      _initialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    if (!appState.isLoading && (_ingredients == null || _wasLoading)) {
      _ingredients = List.from(appState.detectedIngredients);
    }
    _wasLoading = appState.isLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('Confirm Ingredients')),
      body: appState.isLoading
          ? _buildLoadingState()
          : _buildIngredientsList(appState),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(color: AppTheme.primaryColor),
          const SizedBox(height: 24),
          Text(
            'Finding ingredients...',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ],
      ),
    );
  }

  void _removeIngredient(int index) {
    final removedIngredient = _ingredients![index];
    final originalIndex = index;

    setState(() {
      _ingredients!.removeAt(index);
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Removed ${removedIngredient.name}'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            if (!mounted) return;
            setState(() {
              _ingredients!.insert(originalIndex, removedIngredient);
            });
          },
        ),
      ),
    );
  }

  Widget _buildIngredientsList(AppState appState) {
    final ingredients = _ingredients ?? [];

    if (ingredients.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.info_outline, size: 64, color: Colors.grey[400]),
              const SizedBox(height: 24),
              Text(
                'No ingredients detected',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.grey[600]),
              ),
              const SizedBox(height: 12),
              const Text(
                'Try scanning again or add items manually to get started.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () => appState.startIngredientDetection(),
                icon: const Icon(Icons.refresh),
                label: const Text('Scan Again'),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add),
                label: const Text('Add Manually'),
              ),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'AI can make mistakes. Confirm your ingredients before generating meals.',
            style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.builder(
              itemCount: ingredients.length,
              itemBuilder: (context, index) {
                final ingredient = ingredients[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(ingredient.name),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          tooltip: 'Edit',
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                          tooltip: 'Remove',
                          onPressed: () => _removeIngredient(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text('Add Manually'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                appState.confirmIngredients(ingredients);
                Navigator.pushNamed(context, '/meal_mode');
              },
              child: const Text('Confirm Ingredients'),
            ),
          ),
        ],
      ),
    );
  }
}
