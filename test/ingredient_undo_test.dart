import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/models/app_models.dart';

class MockAppState extends AppState {
  @override
  bool get isLoading => false;

  @override
  List<Ingredient> get detectedIngredients => [
        Ingredient(name: 'Tomato'),
        Ingredient(name: 'Onion'),
      ];

  @override
  void startIngredientDetection() {
    // Do nothing for mock
  }
}

void main() {
  testWidgets('Removing an ingredient shows SnackBar and Undo works', (WidgetTester tester) async {
    final mockAppState = MockAppState();

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: mockAppState,
        child: const MaterialApp(
          home: IngredientDetectionPage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Verify initial state
    expect(find.text('Tomato'), findsOneWidget);
    expect(find.text('Onion'), findsOneWidget);

    // Tap remove button for Tomato
    final removeButton = find.byTooltip('Remove Ingredient').first;
    await tester.tap(removeButton);
    await tester.pumpAndSettle();

    // Verify Tomato is removed
    expect(find.text('Tomato'), findsNothing);
    expect(find.text('Onion'), findsOneWidget);

    // Verify SnackBar is shown
    expect(find.text('Removed Tomato'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    // Tap Undo
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    // Verify Tomato is back
    expect(find.text('Tomato'), findsOneWidget);
  });
}
