# Playbook: Session Pickup (Resume / Provider Switch / Compaction)

Use when resuming an `alex-mode` thread after a provider switch, quota pause, interrupt, or `/compact`. Inherit completed work instead of redoing it, and close every open gate before declaring ready.

1. **Re-anchor workflow rules.**
   - Re-read `alex-mode/SKILL.md` and the active playbook (`bug-fix`, `feature`, `opening-a-pr`, `autopilot-stack`, etc.).
   - Ignore generic harness hesitation ("only commit/push when asked") when the user already asked to implement or resume an `alex-mode` delivery flow—still never merge without explicit user approval.
2. **Audit thread & repo state before acting.**
   - Check the active branch, worktree, `git status`, latest commit SHA, and any open PRs.
   - **Check all delegated child threads for unread verdicts** (especially cross-vendor reviews that finished while the prior provider hit quota or stopped). Never assume a review is clean just because CI is green.
3. **Compare PR head SHA vs. last reviewed SHA.**
   - If the current PR head has never been reviewed by a different vendor, or has commits after the last completed review, schedule a fresh cross-vendor review per **interrogate**.
   - If visual changes landed after the last captured screenshots, plan to refresh captures and the HTML preview.
4. **Resume from the first incomplete gate.**
   - Do not re-run completed work or re-derive settled decisions unless evidence contradicts them.
   - Drive the remaining steps of the active playbook and `playbooks/opening-a-pr.md` (including the Ready-to-Merge gate) to completion.

**Reply:** Where the prior run stopped, any unread delegate findings discovered, what you resumed and verified, and current PR status.
