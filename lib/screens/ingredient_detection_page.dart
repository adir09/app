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
  bool _initialized = false;
  bool _wasLoading = false;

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

    if (appState.isLoading) {
      _wasLoading = true;
    }

    if (_wasLoading && !appState.isLoading && _ingredients == null) {
      _ingredients = List.from(appState.detectedIngredients);
    }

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

  Widget _buildIngredientsList(AppState appState) {
    final ingredients = _ingredients ?? [];

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: Colors.orange[50],
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: AppTheme.accentColor.withOpacity(0.2)),
            ),
            child: const Padding(
              padding: EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Icon(Icons.warning_amber_rounded, color: AppTheme.accentColor),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'AI can make mistakes. Confirm your ingredients before generating meals.',
                      style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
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
                          tooltip: 'Edit ingredient',
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                          tooltip: 'Remove ingredient',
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

  void _removeIngredient(int index) {
    final removedIngredient = _ingredients![index];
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
            setState(() {
              _ingredients!.insert(index, removedIngredient);
            });
          },
        ),
      ),
    );
  }
}
