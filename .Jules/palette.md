## 2025-05-14 - Undo Pattern for Destructive Actions
**Learning:** Destructive actions (like removing detected ingredients) should always be accompanied by an "Undo" SnackBar. In Flutter, ensuring local UI edits are preserved across rebuilds requires copying the data from the global state into a local variable only after the initial loading state transitions.
**Action:** Use a `_dataLoaded` flag in `StatefulWidget` to copy data from `Provider` to local state once, and implement `SnackBarAction` for undoing deletions.

## 2025-05-14 - Robust Widget Testing for SnackBars
**Learning:** Flutter widget tests for SnackBars can be brittle if the SnackBar is positioned off-screen or animating.
**Action:** Directly invoke the `onPressed` callback of the `SnackBarAction` widget using `tester.widget<SnackBarAction>(finder).onPressed!()` for more reliable verification of "Undo" logic.
