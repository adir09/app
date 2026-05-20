## 2025-05-15 - [Undo Pattern and Tooltip Accessibility]
**Learning:** Destructive actions like removing detected ingredients should always include an 'Undo' option via SnackBar to reduce user anxiety. Additionally, `IconButton` widgets in Flutter MUST have a `tooltip` property to provide a valid semantic label for screen readers.
**Action:** Always implement a safety net (Undo) for data-removal interactions and audit all icon-only buttons for missing tooltips.
