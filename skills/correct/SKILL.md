---
name: correct
description: "Audit a repository for repeated agent mistakes or unguarded architectural boundaries and enforce each invariant deterministically: architecture, types, lint/CI, behavior tests, then docs last. Use for /correct or /correct audit."
disable-model-invocation: true
---

# Correct

Stop relying on prose reminders to keep a codebase consistent. Encode invariants structurally so code that looks right in a single file is right for the whole repository.

Assume every future contributor is an agent that opens only a few files, copies the nearest existing pattern, and takes the shortest path that compiles.

## Choose mode

- **History mode (default, `/correct`):** Mine recent git commits, reverts, PR review threads, and design-system drift audits for mistake classes that happened **twice** (or once when severe and easy to repeat).
- **Proactive boundary audit (`/correct audit`):** Proactively audit the repository (or named paths/packages) for unguarded boundaries and enforceable prose rules, even before a repeat incident occurs.

## 1. Discover gaps

### In History mode
Inspect recent commits, reverts, PR review comments, workaround comments, and `AGENTS.md` / `CLAUDE.md` rules. Group recurring failures into concrete mistake classes.

### In Proactive boundary audit mode
Audit these five deterministic surfaces in scope:
1. **Written rules currently enforced only by prose:** Inventory `AGENTS.md`, `CLAUDE.md`, and relevant `docs/specs/*`. Flag every claim that a compiler, linter, or test could enforce mechanically.
2. **Module & layer import boundaries:** Shared packages importing app code, UI importing server internals, raw platform primitives used where a shared design-system wrapper exists (e.g., forbidden imports), or circular boundaries.
3. **External data boundaries:** Network/RPC inputs, webhooks, env vars, local storage/SQLite, and third-party SDK payloads that cross into internal logic without schema parsing into typed domain models at the edge.
4. **Type-system invariants:** Repeated shape assumptions, scattered boolean flags that should be discriminated unions, unexhausted switches, or mismatched primitive IDs.
5. **Runtime & CI parity:** Invariants checked only manually or locally that should run automatically in CI (`lint`, `typecheck`, `test`).

Rank findings by blast radius and likelihood of recurrence. Focus on the highest-leverage classes first; do not boil the ocean in one PR.

## 2. Enforce at the highest level that works

Work strictly top-down—only drop to a lower level when higher levels cannot express the constraint:

1. **Architecture:** Give state one owner and each task one supported API. Hide unsafe internals behind module boundaries. Delete legacy patterns or dead examples agents would copy.
2. **Types:** Make illegal states unrepresentable, brand semantic primitives, parse external data once at boundaries, and derive types from authoritative schemas.
3. **Lint / CI check:** Add a linter rule (for example Biome/ESLint forbidden-import or pattern rule) or lightweight repo-structure test whose error message **names the exact replacement file, component, or helper to use**. If legacy violations exist, migrate them in the same wave or ratchet with an explicit allowlist so no new violations can land.
4. **Behavior test:** Add or tighten tests that assert observable invariants so they fail when the contract breaks and stay green across internal refactors.
5. **Docs / agent rules (last resort):** Only for irreducible judgment calls that no mechanical check can catch.

## 3. Prove every new check

- Demonstrate that each new type, lint rule, or test **actually fails on a real past violation or minimal synthetic violation** before passing on the fixed tree.
- Confirm the check runs under the repository's standard local and CI commands.
- Any temporary exception must live inline on the offending line with a concrete reason and clear scope.

## 4. Prune replaced prose

- Whenever a new mechanical check replaces a prose rule in `AGENTS.md` or a spec, delete the duplicate prose or replace it with a compact rule-to-enforcement table so prose never drifts from enforcement.

**Reply:** Each finding/class with its evidence, the enforcement level chosen, why a higher level did not apply, and proof that the new check catches a violation.
