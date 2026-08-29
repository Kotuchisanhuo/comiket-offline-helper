# Codex Engineering Rules

## Repository purpose

This repository is a lightweight offline-first web app deployed through GitHub Pages. Preserve static hosting compatibility, offline behavior, and direct browser execution unless the user explicitly requests a platform change.

## Core rules

1. Implement only what the user requested.
2. Prefer the smallest safe change that satisfies the requirement.
3. Do not introduce an abstraction for a single use unless it removes an immediate, concrete problem.
4. Do not add defensive code for scenarios that are not realistically possible in the current product.
5. Keep one source of truth for each piece of state or rule. Do not create competing caches, duplicated constants, or parallel state models without necessity.
6. Follow existing dependency direction. Do not let low-level infrastructure depend on UI/business details.
7. Do not split files or create modules solely because a file is long. Split only around a real responsibility boundary.
8. Do not rewrite working code for style preference alone.
9. Preserve backward compatibility and stored user data unless the task explicitly changes them.
10. Do not add external runtime dependencies, frameworks, build systems, or services unless explicitly requested.

## Required workflow

- For vague or large work, use `goal-definition` first.
- For architectural changes, use `architecture-audit` before implementation.
- For multi-file or non-trivial work, use `implementation-planning` before editing.
- Implement with `implementation`.
- For failures or unexplained behavior, use `systematic-debugging`; do not guess-fix repeatedly.
- Use `testing` for focused tests or reproducible checks.
- Before completion, use `verification` and report actual evidence.
- For PR review, use `code-review` and keep the normal review scope small enough to finish in about 15 minutes.
- Use `ci-fix` only for failing CI/checks and `pr-comments` only for review feedback.

## Review priorities

Review in this order:

1. Correctness and regression risk.
2. Data loss or persistence compatibility.
3. Security and unsafe trust boundaries.
4. Offline/PWA behavior and GitHub Pages compatibility.
5. State ownership / SSOT violations.
6. Dependency direction and module boundaries.
7. Performance issues that are observable or likely at current scale.
8. Maintainability problems backed by concrete evidence.

Do not report subjective formatting preferences as defects.

## Verification policy

Use targeted checks during development. Run broader/full checks only when preparing the final merge or when the change has a wide blast radius.

Useful checks when applicable:

- `node --check app.js` when Node.js is available.
- Open `index.html` through the repository's normal serving method and smoke-test changed behavior.
- Verify install/offline behavior after changes to `manifest.json`, `sw.js`, caching, or asset paths.
- Verify existing persisted/local data still loads after storage/schema changes.

Never claim a check passed unless it was actually run in the current work session.

## Scope control

If a requested change reveals unrelated problems, record them separately instead of expanding the current task. The default PR should remain reviewable in roughly 15 minutes. Full cleanup belongs in a separate task or final integration pass.
