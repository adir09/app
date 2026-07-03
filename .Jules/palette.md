## 2024-07-03 - SnackBar Undo Pattern for List Removal
**Learning:** Destructive actions (e.g., removing an ingredient) should be accompanied by a 'SnackBar' that includes an 'Undo' action to prevent accidental data loss. This is especially important in AI-driven interfaces where the initial data might need fine-tuning.
**Action:** When implementing item removal, use a local UI state copy first, show a SnackBar with an Undo action, and only commit to global state on final confirmation. Ensure the item is restored to its original index to maintain context.

## 2024-07-03 - Syncing Local State with Provider
**Learning:** When initializing a local list from a Provider state for the purpose of local editing, use a flag (e.g., `_wasLoading`) to capture the transition from `isLoading: true` to `false`. This ensures the local state is populated exactly once when the data becomes available, allowing local mutations to persist across rebuilds until final confirmation.
**Action:** Use `_wasLoading` logic in the `build` method to initialize local state from global state after an async load finishes.
