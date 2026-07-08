## 2025-05-15 - CanvasKit Verification and Undo UX
**Learning:** Destructive actions in list management should always have an Undo SnackBar to prevent data loss. In Flutter Web headless verification, standard selectors often fail due to CanvasKit rendering; using `?enable-semantics=true` and extended wait times (45s+) is essential for visual confirmation.
**Action:** Implement SnackBar-based undo for all item removals and ensure verification scripts account for CanvasKit rendering delays.
