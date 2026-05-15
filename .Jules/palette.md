## 2025-03-24 - [Destructive Action Safety with Undo]
**Learning:** In highly interactive screens like ingredient confirmation, users frequently make mistakes when removing items. Providing a SnackBar with an "Undo" action immediately after removal offers a safety net that is less intrusive than a confirmation dialog, maintaining a smooth user flow.
**Action:** Always accompany item removal or other destructive UI actions with a SnackBar that allows the user to 'Undo' the change, especially when the action is triggered by a single tap.

## 2025-03-24 - [Accessibility Tooltips for IconButtons]
**Learning:** Icon-only buttons (like 'Edit' or 'Remove') lack clear semantic meaning for screen readers and can be ambiguous for users who are unsure what an icon represents.
**Action:** Every `IconButton` must have a `tooltip` property. In Flutter, this automatically provides a semantic label for screen readers and displays a tooltip on long-press/hover.
