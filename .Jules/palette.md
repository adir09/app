## 2025-05-15 - Improving Ingredient Management UX
**Learning:** In Flutter, destructive actions like list item removal should always be accompanied by an "Undo" SnackBar to prevent accidental data loss. Furthermore, accessibility requires that all icon-only buttons have descriptive tooltips.
**Action:** When implementing list item removal, always use a `ScaffoldMessenger` SnackBar with an `Undo` action that restores the item to its original index. Always provide `tooltip` properties to `IconButton` widgets.
