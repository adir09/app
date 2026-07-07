## 2025-05-14 - [Undo Action Stability]
**Learning:** When implementing an 'Undo' action via SnackBar, the callback may be triggered after the widget is disposed if the user navigates away. Calling `setState` without checking `mounted` will cause a crash.
**Action:** Always wrap `setState` in an `if (!mounted) return;` check within SnackBar action callbacks.
