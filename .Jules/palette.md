## 2026-05-18 - [Flutter Web Verification Constraints]
**Learning:** Testing Flutter Web via Playwright in a headless environment is unreliable due to CanvasKit rendering; screenshots often require 15+ seconds to render, and standard text-based selectors may fail if semantic trees are not fully loaded.
**Action:** Use longer wait times (15s+) and prefer direct URL hash navigation for more reliable automated verification when screenshots are needed.

## 2026-05-18 - [State Preservation in Provider Confirmation Flows]
**Learning:** To preserve local UI edits (like ingredient removal) across rebuilds in a Provider-based Flutter app, copy the list from AppState into a local widget variable in `didChangeDependencies` only after the global loading state transitions from true to false.
**Action:** Implement a "sync" flag and check the `isLoading` property before initializing local state from a Provider.
