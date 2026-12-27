# Playbook: Opening a PR

Run at the end of every code playbook before handing work back to the operator.

1. **Check workspace hygiene.**
   - Confirm you are on a dedicated branch/worktree off the intended base (trunk, or the parent PR branch for stacked work).
   - Verify no unrelated changes, temporary debug logs, local credentials, or review screenshots/HTML galleries are staged or untracked inside the commit.
2. **Run local gates.**
   - Run the project's relevant tests, typecheck, and lint/format commands on the committed head.
3. **Shape commits and title.**
   - Keep commits small, ordered, and logical (failing repro/test before or alongside the fix).
   - Use Conventional Commits for the PR title: `type(scope): imperative summary`.
4. **Write a concise PR body (under ~40 lines).**
   - Include these exact `##` headings in order, dropping empty ones (do not invent substitutes like `## What` or `## What changes for users`):
     - `## Why`
     - `## What changed`
     - `## Scope`
     - `## Tradeoffs` (only rejected alternatives a reviewer would ask about)
     - `## Blast Radius`
     - `## Verification` (exact commands run, live surface tested, visual evidence notes, and explicit gaps)
   - Avoid starting a body line with `#123` (GitHub markdown parses `#` at column 0 as an H1 heading; write `PR #123` instead).
   - Keep long tables or run logs in a comment or external artifact rather than bloating the body.
5. **Open and link the PR.**
   - Open ready for review (not draft) unless the user asked for drafts.
   - Link the PR via T3 Code's PR linking tool if creating/pushing via CLI.
   - Start `watch_pull_request` for CI status.
6. **Complete the Ready-to-Merge gate (do not declare ready before all pass):**
   - **Independent cross-vendor review on the current head SHA:** Spawn a fresh read-only reviewer on a different vendor (`../interrogate/SKILL.md`) with `Read <abs-path-to-alex-mode>/worker.md before anything else.` on line 1. If sending an interim update while review is still running, include the reviewer thread's verbatim `link` and state clearly that the workflow is still in progress.
   - **Fix confirmed findings and re-check:** Validate every finding against the code. If any fix commit lands after review, push it and run a fresh targeted cross-vendor re-check on the new head SHA—never skip re-review because "the fix was small".
   - **Refresh visuals if UI changed:** If a fix touched visible behavior or UI state, re-capture affected screenshots and re-render the HTML preview (`../visual-review-pr/SKILL.md`) on the final head SHA.
   - **Green CI on the final head SHA:** Confirm all required checks pass on the latest commit.
   - **Hard stop before merge:** Never merge without explicit user approval. Hand back a concise summary confirming that `reviewed SHA == PR head SHA`, CI is green, and any remaining verification gaps are stated explicitly.
