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
      final appState = Provider.of<AppState>(context, listen: false);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) appState.startIngredientDetection();
      });
      _initialized = true;
    }
  }

  void _removeIngredient(int index) {
    final ingredient = _ingredients![index];
    setState(() => _ingredients!.removeAt(index));
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('Removed ${ingredient.name}'),
      action: SnackBarAction(label: 'Undo', onPressed: () => setState(() => _ingredients!.insert(index, ingredient))),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    // Correct way to initialize from AppState after loading completes
    if (_wasLoading && !appState.isLoading && _ingredients == null) {
       _ingredients = List.from(appState.detectedIngredients);
    }
    _wasLoading = appState.isLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('Confirm Ingredients')),
      body: appState.isLoading ? _buildLoadingState() : _buildIngredientsList(appState),
    );
  }

  Widget _buildLoadingState() => const Center(child: CircularProgressIndicator(color: AppTheme.primaryColor));

  Widget _buildIngredientsList(AppState appState) {
    final ingredients = _ingredients ?? [];
    if (ingredients.isEmpty) return _buildEmptyState();

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('AI can make mistakes. Confirm your ingredients before generating meals.', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
        const SizedBox(height: 24),
        Expanded(child: ListView.builder(
          itemCount: ingredients.length,
          itemBuilder: (context, index) => Card(margin: const EdgeInsets.only(bottom: 12), child: ListTile(
            title: Text(ingredients[index].name),
            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
              IconButton(tooltip: 'Edit ingredient', icon: const Icon(Icons.edit_outlined), onPressed: () {}),
              IconButton(tooltip: 'Remove ingredient', icon: const Icon(Icons.remove_circle_outline, color: Colors.red), onPressed: () => _removeIngredient(index)),
            ]),
          )),
        )),
        const SizedBox(height: 16),
        _buildAddButton(),
        const SizedBox(height: 16),
        SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () {
          appState.confirmIngredients(ingredients);
          Navigator.pushNamed(context, '/meal_mode');
        }, child: const Text('Confirm Ingredients'))),
      ]),
    );
  }

  Widget _buildEmptyState() => Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
    Icon(Icons.inventory_2_outlined, size: 64, color: Colors.grey[400]),
    const SizedBox(height: 16),
    Text('No ingredients detected', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.grey)),
    const SizedBox(height: 24),
    _buildAddButton(),
  ]));

  Widget _buildAddButton() => OutlinedButton.icon(
    onPressed: () {}, // Manual add logic not implemented in original file
    icon: const Icon(Icons.add),
    label: const Text('Add Manually'),
    style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
  );
}
