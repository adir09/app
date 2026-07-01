## 2026-07-01 - [Undo Pattern for List Management]
**Learning:** Destructive actions (like removing detected ingredients) benefit significantly from a non-intrusive "Undo" SnackBar. In Flutter, maintaining a local mutable copy of the Provider state is necessary for responsive edits, but it must be initialized exactly once after async loading to prevent state loss on rebuilds.
**Action:** Use a nullable local list for editable confirmation screens, initializing it from the global state only when the loading phase ends.
