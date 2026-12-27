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
   - Include these `##` headings in order, dropping empty ones:
     - `## Why`
     - `## What changed`
     - `## Scope`
     - `## Tradeoffs` (only rejected alternatives a reviewer would ask about)
     - `## Blast Radius`
     - `## Verification` (exact commands run, live surface tested, visual evidence notes, and explicit gaps)
   - Keep long tables or run logs in a comment or external artifact rather than bloating the body.
5. **Open and link the PR.**
   - Open ready for review (not draft) unless the user asked for drafts.
   - Link the PR via T3 Code's PR linking tool if creating/pushing via CLI.
   - Never merge without explicit user approval.
