## 2025-05-14 - [Accessibility and Interaction Safety in Flutter]
**Learning:** Icon-only buttons in Flutter lack default semantic labels for screen readers. Destructive list actions without "Undo" can lead to user frustration and data loss.
**Action:** Always provide `tooltip` properties for `IconButton` widgets. Implement "Undo" logic using `SnackBar` actions for list item removal, ensuring local state persistence to manage edits before final provider update.
