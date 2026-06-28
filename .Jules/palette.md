
## 2026-06-28 - Ingredient Removal Undo Pattern
**Learning:** For destructive actions in list-based confirmation flows (like ingredient detection), an Undo SnackBar is superior to a confirmation dialog as it preserves the flow's speed while providing a safety net. In Flutter, synchronizing local UI state with Provider-managed async updates requires careful initialization logic (e.g., in the build method or after a loading transition) to ensure user edits aren't overwritten by background refreshes.
**Action:** Use a local list for confirmation screens and only sync once from global state. Always add tooltips to icon-only buttons for accessibility.
