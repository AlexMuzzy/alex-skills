# Playbook: Worktree & Simulator Cleanup

Safety-gated cleanup of stale git worktrees, leftover untracked docs/artifacts, and unused simulators/emulators. This playbook deletes local state with no PR review to catch mistakes, so verify usage before deleting anything.

1. **Snapshot current state.**
   - Record `df -h /`.
   - List all worktrees via `git worktree list --porcelain` (never rely on hand-typed paths; check both `~/.t3/worktrees/` and sibling repo worktrees).
   - List active/open/pinned T3 Code threads (`t3_thread_list`) and open PRs (`gh pr list --state open`) so nothing in use is pruned.
2. **Classify each worktree.**
   - For every non-main worktree, check:
     - Branch merge state against `origin/main` (or the repo's default branch)
     - Unpushed commits (`git log @{u}..HEAD` or against `origin/main`)
     - Tracked uncommitted edits (`git status --porcelain`)
     - Untracked files (distinguish written docs/specs from throwaway scratch files)
     - Whether any open or pinned T3 thread or open PR references that worktree/branch
   - Buckets:
     - **Safe to prune:** clean, merged (or branch pushed and PR closed), and not tied to any open/pinned thread.
     - **Pause for user decision:** has tracked uncommitted edits, unpushed commits, valuable untracked docs, or an active/pinned thread.
3. **Pause on irreversible loss.**
   - Clean, merged, unused worktrees can be pruned immediately.
   - For anything with uncommitted edits, unpushed commits, or ambiguous untracked docs, show a compact table (path, branch, files/commits, source thread if known) and ask before deleting.
4. **Prune confirmed worktrees.**
   - Run `git worktree remove <path>` (use `--force` only on confirmed safe/approved paths), then `git worktree prune`.
   - Delete merged local branches only when no worktree or open PR uses them.
5. **Reclaim simulator & emulator clutter (when requested or disk is tight).**
   - iOS: `xcrun simctl delete unavailable`, `xcrun simctl --set testing delete all`, and list old runtimes (`xcrun simctl runtime list`) before deleting any runtime.
   - Leave at least one primary simulator/emulator clean and ready if the user is actively testing.
   - Check for orphaned local dev servers / Metro processes started by past runs (never blindly `pkill` unrelated user processes).
6. **Verify and report.**
   - Re-run `df -h /` and `git worktree list`.

**Reply:** Disk space before/after, worktrees and simulators removed, and a one-line reason for every item kept or waiting on a decision.
