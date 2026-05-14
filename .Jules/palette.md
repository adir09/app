## 2025-05-24 - Undo Support for Destructive Actions
**Learning:** Destructive actions in mobile-first AI apps (like removing misidentified ingredients) benefit greatly from a "soft" delete (Undo) rather than a hard confirmation dialog, as it keeps the flow fast while providing safety.
**Action:** Always accompany list removals with a SnackBar featuring an 'Undo' action and use `ScaffoldMessenger.of(context).hideCurrentSnackBar()` to ensure feedback is immediate during rapid interactions.
