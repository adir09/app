## 2025-05-15 - Improving Ingredient Confirmation Flow
**Learning:** Destructive actions in lists (like removing an ingredient) significantly benefit from an "Undo" pattern rather than a "Confirm Delete" dialog, as it maintains flow while providing safety. Local UI state should be used to stage changes before committing them to the global application state.
**Action:** Implement a local list copy for confirmation screens and use SnackBars with "Undo" actions for item removals. Add tooltips to icon-only buttons for better accessibility.
