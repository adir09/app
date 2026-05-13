## 2025-05-15 - [Accessibility & Micro-UX]
**Learning:** Icon-only buttons in Flutter require the `tooltip` property to provide semantic labels for screen readers and visual feedback for users. For destructive actions like item removal, an 'Undo' pattern via SnackBar is less intrusive and more delightful than a confirmation dialog.
**Action:** Always check for missing tooltips on `IconButton` widgets. Implement `ScaffoldMessenger.of(context).hideCurrentSnackBar()` followed by a SnackBar with an `Undo` action when items are deleted.
