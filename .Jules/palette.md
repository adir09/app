## 2025-05-15 - Preserving Local State for Destructive Actions
**Learning:** In Provider-based Flutter apps, global state often overwrites local UI edits during rebuilds if not handled carefully. For destructive actions like list item removal, the UI should maintain a local copy of the data that is only initialized from the global state once (e.g., when loading completes).
**Action:** Use a nullable local list and a `_wasLoading` flag to capture the initial global state exactly once. Implement "Undo" by restoring items to their original indices in this local list to maintain user context.
