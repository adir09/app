## 2025-05-14 - [Undo Interaction Pattern]
**Learning:** Destructive actions (like removing an item from a list) should provide an immediate 'Undo' option via SnackBar to reduce user anxiety and prevent data loss. In Flutter, this requires local state management to prevent premature mutation of global providers.
**Action:** When implementing item removal, use a local list copy and a SnackBar with a SnackBarAction for restoration.

## 2025-05-14 - [Accessibility for IconButtons]
**Learning:** Icon-only buttons lack inherent labels for screen readers. In Flutter, the `tooltip` property on `IconButton` automatically provides both a visual hint and a semantic label for accessibility.
**Action:** Always add a descriptive `tooltip` to any `IconButton` that doesn't have an adjacent text label.
