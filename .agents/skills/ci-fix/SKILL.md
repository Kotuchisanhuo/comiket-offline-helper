---
name: ci-fix
description: Diagnose and fix failing GitHub CI/checks for the current branch or pull request. Use only when CI is failing; inspect logs first, summarize the root cause, then make the smallest fix and re-run the relevant check.
---

# CI Fix

1. Identify the exact failing workflow/job/check.
2. Read the relevant logs and distinguish product failure from infrastructure/flaky failure.
3. Summarize the failure and likely root cause before editing.
4. Reproduce locally when feasible.
5. Make the smallest fix that addresses the evidenced cause.
6. Run the targeted local validator when available.
7. Re-run only the failed CI job/check first when supported; avoid restarting unrelated successful work.
8. Report remaining failures separately rather than broadening the patch.

Do not change product behavior merely to silence a broken or misconfigured CI check.
