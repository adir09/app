## 2025-05-15 - [Undo interaction standard]
**Learning:** Destructive actions (e.g., removing an ingredient) should be accompanied by a 'SnackBar' that includes an 'Undo' action to prevent accidental data loss.
**Action:** When implementing 'Undo' for list item removal, ensure the item is restored to its original index in the list to maintain context, rather than simply appending it to the end.
