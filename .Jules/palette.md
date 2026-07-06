## 2025-05-15 - State Synchronization for Local List Edits
**Learning:** When using Provider to manage global state, initializing a local list for editing (e.g., confirming ingredients) requires careful synchronization. Initializing in `build` every time wipes out local changes, while initializing in `initState` might miss async updates from the global state. The best pattern is to initialize the local list exactly once after the global loading state transitions to false.
**Action:** Use a nullable local list and initialize it from global state inside `build` only when `!appState.isLoading && _localList == null`.

## 2025-05-15 - Flutter Widget Testing for SnackBars
**Learning:** SnackBar interactions in Flutter widget tests can fail if the virtual surface size is too small, as they might be rendered off-screen. Additionally, `pumpAndSettle()` is often required to ensure the SnackBar is fully animated and interactive.
**Action:** Set `tester.view.physicalSize` to a larger value (e.g., `Size(1080, 2400)`) in tests involving SnackBars and use `pumpAndSettle()`.
