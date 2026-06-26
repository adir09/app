## 2025-05-14 - Draft State for AI Confirmation
**Learning:** For AI-generated lists where the user is expected to verify and edit, using a local "draft" state allows for immediate feedback and "Undo" actions without polluting the global application state until explicit confirmation. This pattern provides a safety net for AI mistakes while maintaining a clean global state.
**Action:** Implement local state copies for confirmation steps and always include a SnackBar with an Undo action for destructive removal.
