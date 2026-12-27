# Playbook: Bug Fix

Every shipped line must trace to runtime evidence. Do not ship speculative belt-and-suspenders guards.

1. **Reproduce on the current base branch first.**
   - Use **verify-web** or **verify-mobile** (or a minimal local test/script for backend/library bugs) on the matching surface.
   - If the bug does not reproduce on the current base, stop and report what you ran and observed—do not build a fix for an unconfirmed defect.
2. **Isolate the root cause.**
   - Narrow hypotheses using git history, code traces, and temporary runtime logging/instrumentation until one mechanism survives.
   - If two attempts sharing one assumption fail, apply **Attack the Premise**: write down the assumption and test it directly.
3. **Write the failing regression test first (when a cheap test path exists).**
   - Assert observable behavior, not internal implementation details.
4. **Implement the smallest root-cause fix.**
   - Remove temporary debug instrumentation before committing.
   - If the bug reflects a recurring mistake class (for example, forbidden raw component imports or missing boundary parsing), add a structural check (type, lint, or test) in the same wave.
5. **Verify on the same surface.**
   - Re-run the original reproduction step and confirm it now passes.
   - Run targeted tests, typecheck, and lint/format checks.
   - Capture before/after evidence outside Git if the fix is visual.
6. **Open or update the PR and complete the Ready-to-Merge gate** per `playbooks/opening-a-pr.md` (cross-vendor review on final head SHA, confirmed fixes + re-check, refreshed visuals, green CI, hard stop before merge).

**Reply:** What was broken, root cause, fix, failing-then-passing verification evidence, and any remaining verification gaps.
