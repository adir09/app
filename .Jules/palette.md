## 2025-05-14 - [Undo Pattern for Destructive Actions]
**Learning:** Destructive actions like removing an ingredient should be accompanied by an 'Undo' SnackBar to prevent accidental data loss and reduce user anxiety during AI-assisted workflows.
**Action:** Implement a local state copy for lists that users are expected to "confirm" or "edit" to allow for reversible local edits before committing to global state.

## 2025-05-14 - [CanvasKit Headless Verification]
**Learning:** Flutter Web apps rendered with CanvasKit in headless environments (like Playwright) require significantly longer wait times (45s+) for full UI rendering and semantic tree generation.
**Action:** Use `?enable-semantics=true` and extended `time.sleep()` when capturing screenshots for visual verification.
