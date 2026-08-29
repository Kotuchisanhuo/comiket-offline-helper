---
name: implementation-planning
description: Produce a concise executable plan for non-trivial software changes before editing. Use for multi-file work, risky changes, or tasks with dependencies; skip for obvious one-file fixes.
---

# Implementation Planning

1. Identify the smallest set of files and responsibilities that must change.
2. Describe the intended behavior and invariants before implementation details.
3. Order work so foundations precede dependents.
4. Include targeted validation for each risky step.
5. Call out data migrations, compatibility constraints, or rollback concerns when real.
6. Avoid speculative abstractions and unrelated cleanup.
7. Keep tasks small enough to review individually.

A good plan names concrete files/modules, expected behavior, and verification. It should not become a design document unless architecture is actually changing.
