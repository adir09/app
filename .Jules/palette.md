## 2025-05-14 - [Enhance Ingredient Detection UX & Accessibility]
**Learning:** Destructive actions like removing ingredients from a detected list should prioritize "Undo" via SnackBar over confirmation dialogs for a smoother flow. Icon-only buttons in Flutter require `tooltip` for accessibility.
**Action:** Always implement SnackBar with Undo for item removal and ensure `tooltip` is present on all `IconButton` widgets.
