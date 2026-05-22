## 2024-05-23 - [Undo for Destructive Actions]
**Learning:** Destructive actions like removing items from a list should be accompanied by a 'SnackBar' with an 'Undo' action to prevent accidental data loss and improve user confidence. In a Provider-based app, using a local copy of the state during the confirmation phase allows for safe local edits and easy 'Undo' implementation.
**Action:** Always implement 'Undo' patterns for item removal or deletion in confirmation-heavy flows.

## 2024-05-23 - [Accessibility in Flutter IconButtons]
**Learning:** Icon-only buttons MUST have a 'tooltip' property in Flutter. This not only provides hover feedback but also acts as the accessibility label for screen readers.
**Action:** Ensure all IconButton widgets have a descriptive 'tooltip'.
