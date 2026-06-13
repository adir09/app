## 2024-06-13 - [Undo Removal Pattern]
**Learning:** Destructive actions like removing an ingredient should have an "Undo" capability via SnackBar to reduce user anxiety and prevent accidental data loss. In Flutter, this requires isolating local state from global Provider state to handle "draft" edits correctly.
**Action:** Use a local list initialized from Provider once loading is complete. Wrap removal in setState and provide a SnackBarAction to insert the item back at its original index.

## 2024-06-13 - [Accessibility Tooltips]
**Learning:** Icon-only buttons (like person, edit, remove) must have tooltips for screen readers and hover clarity.
**Action:** Always add the 'tooltip' property to IconButton widgets in Flutter.
