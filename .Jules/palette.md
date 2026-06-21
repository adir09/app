# Palette's UX Journal

## 2026-06-21 - Persistent Local State for Destructive Actions
**Learning:** In Flutter applications using Provider for async data (like AI detection), destructive UI actions (removing items) with "Undo" capabilities must operate on a local copy of the state. Synchronizing this local copy from the global Provider requires specific gating logic (e.g., a `_wasLoading` flag) to ensure the local list is initialized exactly once after detection completes, preventing subsequent rebuilds from accidentally overwriting user edits.
**Action:** Initialize local state only when `!appState.isLoading && (_ingredients == null || _wasLoading)`.
