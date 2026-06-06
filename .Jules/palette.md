## 2025-05-15 - Improving Ingredient Confirmation UX

**Learning:** Destructive actions in list-based confirmation screens benefit significantly from a non-destructive "Undo" pattern. In Flutter, implementing this requires careful management of local state vs. global state to ensure "Undo" restores the item to its original index, maintaining the user's spatial context.

**Action:** Always wrap ingredient removal in a SnackBar with an Undo action and preserve the original index for restoration. Add tooltips to all icon-only buttons to ensure screen reader accessibility and hover feedback.
