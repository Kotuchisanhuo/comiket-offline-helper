# Codex setup for this repository

This repository includes project-level Codex instructions and Agent Skills.

## Included

- `AGENTS.md` — repository engineering rules.
- `.agents/skills/goal-definition/`
- `.agents/skills/architecture-audit/`
- `.agents/skills/implementation-planning/`
- `.agents/skills/implementation/`
- `.agents/skills/systematic-debugging/`
- `.agents/skills/testing/`
- `.agents/skills/code-review/`
- `.agents/skills/verification/`
- `.agents/skills/ci-fix/`
- `.agents/skills/pr-comments/`

## Recommended workflow

For a normal feature:

`goal-definition` (only if ambiguous) → `implementation-planning` (if non-trivial) → `implementation` → `testing` → `verification`

For a bug:

`systematic-debugging` → `implementation` → `testing` → `verification`

For structural work:

`architecture-audit` → `implementation-planning` → `implementation` → `code-review` → `verification`

For GitHub work:

- Failing checks: `ci-fix`
- Review feedback: `pr-comments`
- Final review: `code-review`

## Project-level use

Open this repository in Codex. The repository contains its skills under `.agents/skills` and engineering rules in `AGENTS.md`.

## Optional Windows global install

If your Codex environment does not discover repository-level skills, run from PowerShell:

```powershell
.\tools\install-codex-skills.ps1 -Mode Global
```

This copies the repository's skills to:

```text
%USERPROFILE%\.agents\skills
```

Run without `-Mode Global` to only confirm the project-local installation.

## Engineering philosophy

- Implement only requested behavior.
- Prefer small, reviewable changes.
- Do not create single-use abstractions without a concrete need.
- Avoid speculative defensive code.
- Keep state and rules single-sourced.
- Use targeted checks during development; run broad checks at final integration.
- Do not claim completion without current verification evidence.
