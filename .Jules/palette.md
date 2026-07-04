## 2026-07-04 - [Undo SnackBar for destructive actions]
**Learning:** Destructive actions (like removing an item from a list) should be accompanied by an immediate feedback mechanism with an "Undo" option. This reduces user anxiety and prevents accidental data loss without requiring disruptive confirmation dialogs.
**Action:** When implementing item removal, use a SnackBar with an Undo action and ensure the item is restored to its original index.
