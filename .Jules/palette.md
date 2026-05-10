## 2026-05-10 - [Undo Action for Destructive Operations]
**Learning:** Destructive actions like removing an ingredient from a list can be accidental. Adding an "Undo" action via a SnackBar provides a safety net that improves user confidence and delight without adding modal friction.
**Action:** Always include an 'Undo' option for list item removals or other reversible destructive actions.

## 2026-05-10 - [Consistent Information Styling]
**Learning:** Reusing existing design patterns (like the SmartReminder card) for other types of information (like AI warnings) creates a more cohesive and professional feel throughout the app.
**Action:** Look for existing patterns for tips, warnings, or reminders before creating new UI elements for informational text.

## 2026-05-10 - [Accessibility via Tooltips]
**Learning:** IconButton widgets in Flutter often lack semantic labels if not provided. Adding a `tooltip` property not only provides a label for screen readers but also improves UX for sighted users on hover/long-press.
**Action:** Ensure every IconButton has a descriptive `tooltip` property.
