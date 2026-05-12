## 2025-05-15 - [Undo SnackBar for Destructive Actions]
**Learning:** Destructive actions (e.g., removing an ingredient) should be accompanied by a 'SnackBar' that includes an 'Undo' action to prevent accidental data loss and provide a safety net for users.
**Action:** Always implement an 'Undo' mechanism using `ScaffoldMessenger` and `SnackBarAction` when allowing users to delete or remove items from a list.
