## 2025-05-15 - [Ingredient Confirmation UX & State Preservation]
**Learning:** In a Provider-based Flutter app, local UI state (like a list of items being edited before confirmation) must be copied from the global state once loading is complete. Relying solely on `Provider.of(context)` in the `build` method for an editable list causes loss of local changes (like removals) whenever the parent or global state triggers a rebuild.
**Action:** Use a combination of `didChangeDependencies` and a `_wasLoading` flag to detect the transition from 'loading' to 'ready', and perform a one-time copy of the data into local state.

## 2025-05-15 - [Forgiveness Pattern with SnackBars]
**Learning:** Destructive actions in lists (like removing an ingredient) should follow the "Undo" pattern rather than a confirmation dialog to keep the flow fast but safe.
**Action:** Implement SnackBar with an `Undo` action. Ensure `hideCurrentSnackBar()` is called before showing a new one to prevent lag during rapid interactions.
