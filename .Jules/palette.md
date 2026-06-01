# Palette's Journal - Critical UX/Accessibility Learnings

## 2025-05-14 - Robust Undo Pattern for List Removal
**Learning:** When implementing 'Undo' for list item removal in a Flutter app using Provider, it's safer to copy the global state into a local widget list. This allows for immediate UI feedback (removal and restoration) without triggering global state notifications until the user explicitly 'Confirms' the final list.
**Action:** Use a local `List` and capture the `originalIndex` during removal to ensure 'Undo' restores the item to its previous position, preserving the user's spatial context.

## 2025-05-14 - Accessibility for Icon-Only Actions
**Learning:** Icon-only buttons (like 'remove' or 'edit' in lists) are inaccessible to screen readers without a 'tooltip' or 'semanticLabel'. In Flutter, while `IconButton` has a `tooltip` property, standard buttons like `OutlinedButton` should be wrapped in a `Tooltip` widget.
**Action:** Always provide tooltips for interactive icons to improve both screen reader support and hover discoverability on web/desktop.
