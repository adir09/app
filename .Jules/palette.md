## 2026-05-30 - Improving Destruction Feedback and Accessibility in Ingredient Detection

**Learning:** Destructive actions like removing items from a list should always provide a way to 'Undo', especially in mobile-first AI apps where user input is key. Using tooltips for icon-only buttons is a non-negotiable for accessibility in this project.

**Action:** Implement 'Undo' SnackBars for removals and 'tooltip' properties for all icon-only buttons in future features. Always ensure local state management for UI edits to prevent premature global state updates during the confirmation phase.
