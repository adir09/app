## 2025-05-14 - Improving Ingredient Detection UX

**Learning:** When implementing 'Undo' for list item removal in Flutter, preserving the item's original index provides a much smoother user experience than simply appending it. Also, asynchronous state updates triggered in lifecycle methods like `didChangeDependencies` must be wrapped in `WidgetsBinding.instance.addPostFrameCallback` to avoid 'setState() during build' errors, especially when using Provider.

**Action:** Always capture the index of the removed item and use `list.insert(index, item)` in the 'Undo' action. Ensure side effects in lifecycle hooks are scheduled after the current frame.
