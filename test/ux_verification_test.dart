import 'dart:io';
import 'dart:typed_data';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:fridgy_ai/providers/app_state.dart';
import 'package:fridgy_ai/screens/ingredient_detection_page.dart';
import 'package:fridgy_ai/screens/meal_recommendations_page.dart';

void main() {
  testWidgets('IngredientDetectionPage has tooltips and undo snackbar', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final appState = AppState();

    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: const IngredientDetectionPage(),
        ),
      ),
    );

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.byTooltip('Edit ingredient'), findsAtLeastNWidgets(1));
    expect(find.byTooltip('Remove ingredient'), findsAtLeastNWidgets(1));

    final firstIngredientName = appState.detectedIngredients.first.name;
    expect(find.text(firstIngredientName), findsOneWidget);

    await tester.tap(find.byTooltip('Remove ingredient').first);
    await tester.pumpAndSettle();

    expect(find.text(firstIngredientName), findsNothing);
    expect(find.text('Removed $firstIngredientName'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    expect(find.text(firstIngredientName), findsOneWidget);
  });

  testWidgets('MealRecommendationsPage has tooltip for save button', (WidgetTester tester) async {
    final appState = AppState();
    appState.generateMockRecommendations();

    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: const MealRecommendationsPage(),
        ),
      ),
    );

    // We only pump once to avoid network image errors causing test failure
    // We also swallow any asynchronous errors from NetworkImage
    await tester.pump();
    tester.takeException();

    // Check for tooltip
    expect(find.byTooltip('Save meal'), findsAtLeastNWidgets(1));
  });
}
