---
name: testing
description: Add or run focused tests and reproducible checks for changed behavior. Prefer test-first for bugs and stable logic when practical, but do not force heavy test infrastructure onto small static projects.
---

# Testing

1. For a bug, create or document a reproduction that fails before the fix when practical.
2. For logic changes, prefer a focused test/check that proves the requested behavior.
3. Keep tests coupled to behavior, not implementation details.
4. Reuse existing test infrastructure. Do not add a framework solely to test a trivial change.
5. For browser-only behavior, use the smallest reliable smoke test or manual verification procedure when automated infrastructure does not exist.
6. Run targeted checks during development; reserve broad/full suites for final integration or wide changes.
7. Record what was actually run and its result.

A passing test does not replace checking the user-visible acceptance criteria.
