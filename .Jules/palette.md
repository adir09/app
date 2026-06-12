## 2026-06-12 - Destructive Action Undo Pattern

**Learning:** Destructive actions, such as removing an item from a confirmed list (e.g., ingredients detected by AI), should always be accompanied by an immediate feedback mechanism with an 'Undo' option. This reduces user anxiety and provides a safety net for accidental interactions. In Flutter, the `SnackBar` with a `SnackBarAction` is the standard way to implement this, but it requires careful management of local state to ensure the item can be restored to its original index.

**Action:** When implementing item removal, save the item and its index before removal, and use `ScaffoldMessenger.of(context).hideCurrentSnackBar()` before showing a new one to ensure responsiveness. Wrap the restoration logic in `setState` to update the UI immediately.
