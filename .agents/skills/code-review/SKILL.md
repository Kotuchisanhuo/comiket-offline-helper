---
name: code-review
description: Review code changes for correctness, regressions, security, state ownership, architecture, performance, and maintainability. Use on diffs/PRs; keep normal review scope small enough to complete in about 15 minutes.
---

# Code Review

Review the actual diff plus enough surrounding code to understand behavior.

Prioritize:
1. Incorrect behavior and regressions.
2. Data loss / persistence compatibility.
3. Security and trust-boundary mistakes.
4. Broken offline/PWA or deployment behavior.
5. SSOT violations and duplicated state/rules.
6. Dependency-direction or responsibility-boundary violations.
7. Observable performance problems.
8. Missing validation/tests for meaningful behavior changes.
9. Documentation that now contradicts code.

For each finding, provide severity, file/line, evidence, impact, and the smallest fix.

Do not report formatting taste, file length alone, hypothetical future requirements, or abstraction preferences without a concrete current cost. If the diff is too broad for a focused review, identify the highest-risk slice first rather than pretending to review everything deeply.
