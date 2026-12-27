# Playbook: Investigation

Investigation requests are read-only. They produce a cited explanation, diagnosis, or recommendation—not a code change or PR.

1. **Confirm read-only scope.**
   - If the user asks to investigate, assess, explore, audit, or compare options, do **not** edit tracked files, commit, or open a PR until they explicitly ask you to implement.
2. **Trace the real system.**
   - Inspect the actual code paths, git history, configs, or live app behavior (via **verify-web** / **verify-mobile** in read-only mode when runtime measurements matter).
   - Keep temporary scripts or measurements outside the git working tree.
3. **Form a candid recommendation.**
   - State what you measured vs. inferred.
   - If comparing options, present a concise tradeoffs table and recommend the smallest coherent path.
   - Push back if the premise is flawed or the proposed change doesn't earn its place.
4. **Stop and hand back.**
   - Wait for the user to choose a direction or ask you to implement (then route to `playbooks/bug-fix.md`, `playbooks/feature.md`, or `playbooks/autopilot-stack.md`).

**Reply:** Direct conclusion first, key findings with exact file/line or measured evidence, recommended option with tradeoffs, and explicit verification gaps.
