---
name: systematic-debugging
description: Diagnose bugs, failed tests, runtime errors, regressions, and unexplained behavior by reproducing first, locating the root cause, testing one hypothesis at a time, and applying the smallest fix. Use whenever behavior is not understood.
---

# Systematic Debugging

1. Reproduce the failure with the smallest reliable case.
2. Capture the exact symptom, error, inputs, environment, and last known-good behavior when available.
3. Trace the failing path until the first incorrect state or assumption is found.
4. Form one concrete root-cause hypothesis.
5. Test that hypothesis with the smallest observation or experiment possible.
6. Only after evidence supports the hypothesis, make the smallest corrective change.
7. Re-run the original reproduction and nearby regression checks.
8. If the fix fails, do not pile on another guess. Return to diagnosis with the new evidence.
9. After repeated failed fixes, reconsider whether the current design or assumption is wrong before continuing.

Never hide failures with broad catch blocks, retries, defaults, or null checks unless they address the actual root cause.
