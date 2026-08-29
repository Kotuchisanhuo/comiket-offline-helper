---
name: verification
description: Verify a software change before claiming completion. Use after implementation, debugging, or review fixes. Require current-session evidence rather than assumptions.
---

# Verification

1. Re-read the requested acceptance criteria.
2. Run the narrowest checks that directly prove the changed behavior.
3. Re-run the original bug reproduction when fixing a defect.
4. Check nearby regressions proportional to the blast radius.
5. Run broader/full checks only for final integration or wide changes.
6. For UI/offline work, verify the real user path when practical.
7. Report exactly what was run, what passed, what was not run, and any remaining risk.

Never say "fixed", "working", "all tests pass", or equivalent without fresh evidence from the current work session.
