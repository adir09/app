## 2026-06-02 - Undo Pattern for Destructive Actions
**Learning:** Destructive actions (e.g., removing an ingredient) should be accompanied by a 'SnackBar' that includes an 'Undo' action to prevent accidental data loss. In Flutter, use 'ScaffoldMessenger.of(context).hideCurrentSnackBar()' before showing a new SnackBar to ensure the feedback is immediate during rapid interactions.
**Action:** Always include 'Undo' for item removal and ensure 'hideCurrentSnackBar()' is called to maintain UI responsiveness.
