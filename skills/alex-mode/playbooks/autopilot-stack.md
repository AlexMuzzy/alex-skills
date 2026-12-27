# Playbook: Autopilot Stack (Autonomous to Review, Stop Before Merge)

Use when driving multiple independent or staged workstreams to review-ready PRs in parallel while keeping the human in control of every merge.

1. **Confirm scope and dependencies.**
   - List each workstream, whether it is independent (off trunk) or stacked (depends on a parent PR's branch), and the acceptance criteria.
   - Write a compact status table in the lead thread.
2. **Spawn one isolated owner per workstream.**
   - Use `delegate_task` with `isolation: "worktree"` so each PR has its own clean checkout.
   - Line 1 of every kickoff: `Read <abs-path-to-alex-mode>/worker.md before anything else.`
   - Give each owner its goal, exact scope, base branch, required verification (tests + **verify-web** / **verify-mobile**), and explicit instruction to **open the PR ready for review (or draft if requested) and never merge**.
   - Stage dependent workstreams only on the parent PR branch they truly build on; run independent workstreams directly off trunk.
3. **Run independent cross-vendor review on each code-ready PR.**
   - Once an owner reports a code-ready head (tests/lint/typecheck passing and live self-proof captured), spawn a fresh cross-vendor reviewer per **interrogate** (for example, Gemini 4 Neon when Claude/Codex built; Claude Opus when Gemini built).
   - Reviewers are read-only and never post directly on GitHub unless asked.
4. **Verify findings, fix real issues, refresh visuals.**
   - Validate every reviewer finding against the code before changing anything.
   - Fix confirmed issues (small fixes directly, larger ones via a fresh delegate), re-run checks, and **refresh any screenshots invalidated by the fix**.
   - If a major change lands after review, run a fresh targeted re-check on the new head.
5. **Ensure green CI and prepare the review handoff.**
   - Watch PR checks (`watch_pull_request`) until green; fix only failures caused by the PR.
   - For visual PRs, assemble a tabbed before/after HTML preview per **visual-review-pr**.
6. **Hard stop before merge.**
   - Do not merge any PR without explicit operator approval.
   - Hand off using **ketchup** format: inline visuals/preview, one bullet per PR (link, user-facing change, verification evidence, reviewer verdict, risk, and explicit gaps).
