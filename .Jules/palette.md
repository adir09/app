## 2025-05-14 - [Undo Pattern for List Removal]
**Learning:** Adding an 'Undo' action via a SnackBar for destructive list interactions (like removing an ingredient) significantly improves user confidence and provides a safety net for accidental interactions. This is especially important in AI-driven interfaces where users are already in a "review and correct" mindset.
**Action:** Always implement the 'Undo' pattern for list item removals in Flutter using `ScaffoldMessenger` and `SnackBarAction`. Ensure the item is restored to its original index to maintain the list's order and context.

## 2025-05-14 - [Accessibility for IconButtons]
**Learning:** Tooltips on icon-only buttons are essential for both screen reader accessibility and provide helpful visual hints for mouse users.
**Action:** Ensure every `IconButton` has a descriptive `tooltip` property.
