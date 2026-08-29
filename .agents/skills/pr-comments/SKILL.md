---
name: pr-comments
description: Address GitHub pull-request review comments without expanding scope. Use when a PR has requested changes or review threads that require code updates or explanations.
---

# PR Comments

1. Read the full review thread and the code it refers to.
2. Classify each comment: code change, clarification, disagreement, or already resolved.
3. Handle concrete correctness/security/regression comments first.
4. Make the smallest code change that resolves the requested issue.
5. Do not combine unrelated cleanup with review fixes.
6. Run targeted verification for each behavioral change.
7. Reply with what changed and evidence when appropriate.
8. Do not mark a thread resolved until the concern is actually addressed.
9. If a review request conflicts with project rules or would introduce a regression, explain the conflict rather than implementing blindly.

Keep PR-comment work bounded to the PR's intended scope.
