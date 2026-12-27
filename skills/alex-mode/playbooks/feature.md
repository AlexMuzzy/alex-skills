# Playbook: Feature

Ship the smallest coherent feature that satisfies the user's goal, proven on the real surface and independently reviewed before handoff.

1. **Frame goal and constraints.**
   - Check `docs/specs/` (or equivalent project specs) and existing local patterns before designing.
   - Choose the smallest coherent shape (Laziness Protocol). Avoid speculative abstractions or one-caller wrappers.
2. **Isolate workspace.**
   - Work in a dedicated branch or worktree off the intended base (trunk, or parent PR branch for stacked work)—never mix unrelated changes in the main checkout.
3. **Implement in small, verifiable units.**
   - Keep commits ordered and logical.
   - Add focused tests covering observable behavior and key edge cases.
   - Update relevant specs if public behavior, data model, or API contracts change.
4. **Assess blast radius when risky.**
   - If the change touches shared packages, core UI primitives, auth/billing, migrations, or native patches, run **blast-radius** (`../blast-radius/SKILL.md`) and prove load-bearing assumptions by running code.
5. **Prove on the real surface.**
   - Run relevant tests, typecheck, and lint/format checks.
   - For user-facing web or mobile changes, verify live flows with **verify-web** or **verify-mobile** and capture before/after evidence outside Git.
6. **Open PR and complete the Ready-to-Merge gate.**
   - Follow `playbooks/opening-a-pr.md` all the way through cross-vendor review, confirmed fixes + re-check, refreshed visuals, and green CI—then stop before merge.

**Reply:** Goal met, user-facing changes, verification evidence, reviewer verdict, and any remaining verification gaps.
