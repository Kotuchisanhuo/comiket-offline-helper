---
name: architecture-audit
description: Audit software architecture before broad structural changes or when maintainability problems are suspected. Focus on boundaries, dependency direction, SSOT, YAGNI, KISS, over-abstraction, state ownership, persistence, performance, tests, and documentation drift. Read-only by default.
---

# Architecture Audit

## Inspect

- Responsibility and module boundaries.
- Dependency direction and accidental coupling.
- State ownership and single source of truth.
- Duplicate rules, caches, constants, or parallel models.
- Abstractions with zero or one real consumer.
- Speculative extensibility and premature generalization.
- Error-handling complexity unsupported by realistic failure modes.
- Persistence/schema compatibility and migration risk.
- Observable performance risks at current scale.
- Tests/guards around critical behavior.
- Documentation that no longer matches implementation.

## Principles

- A large file is not automatically a bad module.
- Two similar occurrences do not automatically justify an abstraction; prefer the rule of three unless the duplication already creates a concrete consistency risk.
- Do not recommend a rewrite when a local fix is sufficient.
- Do not report taste-based findings.
- Every finding must name evidence, impact, and the smallest reasonable remediation.

## Output

Rank findings: Critical / High / Medium / Low. Separate confirmed problems from optional improvements. Do not edit code unless the user explicitly asks for implementation after the audit.
