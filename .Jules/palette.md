## 2025-05-15 - Preservation of Local UI Edits in Provider-based Apps
**Learning:** In Flutter apps using the Provider pattern for global state, local UI edits (like ingredient removal or list reordering) can be accidentally overwritten during rebuilds if the `build` method directly references the Provider's list.
**Action:** Copy the list from `AppState` into a local widget variable (e.g., in `build` or `didChangeDependencies`) only after the global loading state transitions to false. Use a flag like `_initializedIngredients` to ensure this copy happens exactly once per session.
