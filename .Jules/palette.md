## 2024-05-25 - Forgiving Interactions and Accessibility
**Learning:** Destructive actions, such as removing a detected ingredient, can be made more pleasant and safer by providing an immediate "Undo" option via a SnackBar. Additionally, in Flutter, the `tooltip` property on `IconButton` is essential for both screen reader support (ARIA equivalent) and visual user guidance.
**Action:** Always accompany item removal with an Undo SnackBar and ensure all icon-only buttons have descriptive tooltips.

**Learning:** To allow local UI state (like a list being edited) to diverge from global Provider state while still initializing from it, wait for loading to finish and then clone the list into a local variable. Use `WidgetsBinding.instance.addPostFrameCallback` for triggering side-effects in `didChangeDependencies` to avoid build-phase state updates.
**Action:** Use a nullable local list variable and initialize it in the `build` method once the global state's `isLoading` is false.
