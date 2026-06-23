## 2025-05-14 - [Undo for Destructive Actions]
**Learning:** Destructive actions like removing an item from a list should always be accompanied by an "Undo" pattern. In Flutter, this is best implemented using a local state copy and a SnackBar with a SnackBarAction to restore the item at its original index.
**Action:** Always check if list removal actions provide an undo mechanism and implement it using `ScaffoldMessenger`.

## 2025-05-14 - [Flutter State Initialization Pattern]
**Learning:** To safely synchronize a local UI list with an asynchronous Provider state update after the initial build, use a `_wasLoading` flag that captures when `appState.isLoading` transitions from true to false. This avoids 'setState() during build' errors and ensures initialization happens exactly once when data is actually ready.
**Action:** Use the `_wasLoading` transition pattern in `build` or `didChangeDependencies` for components that need to locally modify global state results.
