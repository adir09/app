## 2025-05-15 - [Undo Pattern for List Removal]
**Learning:** Destructive actions like removing ingredients from a list should always have an 'Undo' option via a SnackBar to prevent accidental data loss. To ensure the context is maintained, the item should be restored to its original index.
**Action:** Use a local list copy in stateful widgets when capturing global state for local edits, and implement SnackBarAction for Undo logic.

## 2025-05-15 - [WidgetsBinding.instance.addPostFrameCallback]
**Learning:** Calling methods that notify listeners (like `appState.startIngredientDetection()`) inside `didChangeDependencies` or `initState` can trigger 'setState() during build' exceptions if they are not deferred.
**Action:** Wrap such calls in `WidgetsBinding.instance.addPostFrameCallback((_) { ... });` to ensure they run after the build phase.
