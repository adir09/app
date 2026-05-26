## 2026-05-26 - Improving Ingredient Removal UX
**Learning:** Destructive actions like removing detected ingredients should always have an 'Undo' option via a SnackBar to prevent user frustration from accidental taps. Additionally, in Flutter, accessibility tooltips on icon-only buttons are essential for screen reader support.
**Action:** Always wrap list item removals in a SnackBar with an 'Undo' action and ensure all IconButtons have the `tooltip` property set.
