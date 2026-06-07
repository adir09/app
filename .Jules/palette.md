## 2025-05-14 - Undo Pattern for List Item Removal
**Learning:** Destructive actions like removing items from a confirmed list (e.g., ingredients) should always offer a way to reverse the action. Providing an 'Undo' action in a SnackBar is an effective pattern. To maintain user context, the item must be restored to its original index rather than appended to the end.
**Action:** Implement 'Undo' with index-preservation for all list-based removals and ensure existing SnackBars are dismissed before showing new ones to prevent interaction lag.

## 2025-05-14 - Flutter Web Verification Constraints
**Learning:** Verifying Flutter Web applications in a headless environment (like Playwright) is significantly hampered by CanvasKit rendering, which can result in blank screenshots or timeout errors even with 20s+ waits. Text-based selectors are unreliable unless semantic trees are fully loaded.
**Action:** Rely more heavily on Flutter Widget Tests for interaction verification and use Playwright primarily for basic smoke tests or navigation checks, appending `?enable-semantics=true` to URLs.
