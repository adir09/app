import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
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
      if (appState.detectedIngredients.isEmpty && !appState.isLoading) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) appState.startIngredientDetection();
        });
      } else if (!appState.isLoading) {
        _ingredients = List.from(appState.detectedIngredients);
      }
      _initialized = true;
    }
  }

  void _removeIngredient(int index) {
    final removed = _ingredients!.removeAt(index);
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('Removed ${removed.name}'),
      action: SnackBarAction(
        label: 'Undo',
        onPressed: () => setState(() => _ingredients!.insert(index, removed)),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    if (_wasLoading && !appState.isLoading && _ingredients == null) {
      _ingredients = List.from(appState.detectedIngredients);
    }
    _wasLoading = appState.isLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('Confirm Ingredients')),
      body: appState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : (_ingredients == null || _ingredients!.isEmpty)
              ? _buildEmptyState()
              : _buildList(appState),
    );
  }

  Widget _buildEmptyState() => Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.search_off, size: 64, color: Colors.grey),
          const Text('No ingredients found'),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/scan'),
            child: const Text('Scan Again'),
          ),
        ]),
      );

  Widget _buildList(AppState appState) => Column(children: [
        Expanded(
          child: ListView.builder(
            itemCount: _ingredients!.length,
            itemBuilder: (context, i) => ListTile(
              title: Text(_ingredients![i].name),
              trailing: IconButton(
                icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                tooltip: 'Remove',
                onPressed: () => _removeIngredient(i),
              ),
            ),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            appState.confirmIngredients(_ingredients!);
            Navigator.pushNamed(context, '/meal_mode');
          },
          child: const Text('Confirm Ingredients'),
        ),
      ]);
}
