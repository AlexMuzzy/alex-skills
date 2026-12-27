---
name: correct
description: "Find mistakes agents keep repeating in a repository and make each one impossible at the highest enforceable layer: architecture, types, lint/CI, behavior tests, then docs last. Use for /correct."
disable-model-invocation: true
---

# Correct

Stop repeating the same review corrections in prose. Change the repository so future agents cannot make the mistake in the first place.

Assume every future contributor is an agent that opens only a few files, copies the nearest existing pattern, and takes the shortest path that compiles. Design the repo so code that looks right locally is right globally.

## 1. Identify repeat mistake classes

Inspect recent commits, reverts, PR review findings, design-system drift audits, and `AGENTS.md` / `CLAUDE.md` rules. Group failures into mistake classes. A class qualifies once it has occurred **twice** (or once when severe and easy to repeat).

## 2. Fix each class at the highest level that works

Work strictly top-down—only drop to a lower level when higher levels cannot express the constraint:

1. **Architecture:** Give state one owner and each task one supported API. Hide unsafe internals behind module boundaries. Delete legacy patterns or dead examples agents would copy.
2. **Types:** Make illegal states unrepresentable, brand semantic primitives, and parse external data at system boundaries.
3. **Lint / CI check:** Add a linter rule (e.g. Biome/ESLint forbidden import or pattern rule) or lightweight repo test whose error message **names the exact replacement file, component, or helper to use**. If legacy violations exist, either migrate them in the same wave or ratchet so no new violations can land.
4. **Behavior test:** Add or tighten tests that assert observable behavior so they fail when the invariant breaks and stay green across internal refactors.
5. **Docs / agent rules (last resort):** Only for irreducible judgment calls that no mechanical check can catch.

## 3. Prove each new check

- Demonstrate that each new type, lint, or test **actually fails on a real past violation** before passing on the fixed tree.
- Ensure the check runs both locally and in CI.
- Any temporary exception must sit on the offending line with a reason and clear scope.

## 4. Keep prose lean

- If a new mechanical check replaces an existing prose rule in `AGENTS.md` or a skill, delete the redundant prose or replace it with a compact rule-to-enforcement table.

**Reply:** Each mistake class with its evidence, the enforcement level chosen, why a higher level didn't apply, and proof that the new check catches the violation.
