## 2025-05-15 - [Forgiveness & Accessibility in Flutter]
**Learning:** Destructive actions like item removal should always be undoable via SnackBars. In Flutter, `IconButton` widgets require the `tooltip` property to be accessible to screen readers.
**Action:** Always wrap `startDetection` style calls in `addPostFrameCallback` and use local list copies for "confirmable" UI patterns to enable Undo functionality.
