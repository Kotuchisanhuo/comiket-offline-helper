---
name: implementation
description: Implement a requested software change using the smallest safe patch, preserving existing architecture and behavior unless explicitly changed. Use after planning for non-trivial work or directly for straightforward changes.
---

# Implementation

1. Read the nearest `AGENTS.md` and relevant code before editing.
2. Preserve existing behavior outside the requested scope.
3. Prefer modifying existing structures over adding new layers.
4. Add an abstraction only when it solves a present multi-consumer or consistency problem.
5. Keep state ownership explicit; avoid duplicate sources of truth.
6. Do not add dependencies, frameworks, services, or build tooling unless requested.
7. Make the smallest coherent patch that satisfies the acceptance criteria.
8. Run targeted checks after meaningful edits.
9. Hand off unexplained failures to `systematic-debugging` rather than stacking guesses.
10. Before declaring completion, use `verification`.

Do not combine unrelated refactors with feature work.
