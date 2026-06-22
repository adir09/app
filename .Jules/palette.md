## 2025-05-14 - Undo-able List Item Removal
**Learning:** Implementing 'Undo' for destructive actions like list item removal significantly reduces user anxiety and prevents accidental data loss. Restoring the item to its original index maintains the user's mental model of the list's structure.
**Action:** Always provide a SnackBar with an 'Undo' action when a user removes an item from a list, especially during critical flows like data confirmation.

## 2025-05-14 - IconButton Accessibility in Flutter
**Learning:** Icon-only buttons are inaccessible to screen readers unless they have a `tooltip` property. In Flutter, the `tooltip` also provides hover feedback on web/desktop and long-press feedback on mobile, making it a dual-purpose UX and a11y win.
**Action:** Every `IconButton` must have a descriptive `tooltip` property.
