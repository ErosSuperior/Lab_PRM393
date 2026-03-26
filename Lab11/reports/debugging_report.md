# Lab 11.4 Part B - Debugging Report

## 1. Potential Layout Issue
One potential layout issue discovered was a **RenderFlex overflow** when task titles are excessively long. In the `TaskListScreen`, the task title was initially placed inside a `Row` without an `Expanded` or `Flexible` widget. In DevTools, this appeared as a yellow and black striped warning in the Widget Inspector.

**How DevTools helps:** The Widget Inspector highlights overflow errors visually and provides the exact constraints of the parent and the required size of the child, allowing for quick adjustments (e.g., wrapping with `Expanded`).

## 2. Potential Performance Issue
A potential performance issue was identified in the `ListView` rebuilds. When adding a new task, the entire `TaskListScreen` was sometimes rebuilding, which could lead to stuttering (jank) in very large lists. The Performance Timeline showed red bars indicating frame times exceeding 16ms during specific operations.

**How DevTools helps:** The Performance Timeline allows tracing the exact function calls and rebuild cycles. By observing the "Rebuilds" tab, we can identify which widgets are rebuilding unnecessarily and optimize them using `const` constructors or more granular state management (e.g., `Consumer` widgets in Riverpod).

---
## Conclusion
Using DevTools in conjunction with written tests ensures that the app not only functions correctly (logic) but also performs efficiently and displays correctly across different screen sizes.
