---
name: ketchup
description: "Catch the user up on what changed in this thread since their last message, in plain language and inline visuals, with every pending decision decidable from the reply alone. Use for /ketchup."
disable-model-invocation: true
---

# Ketchup

Catch the user up on everything that happened since **their last message** (background notifications and subagent completions do not count as user messages), and lay out every call waiting on them so they can decide from this reply alone—even on mobile.

## 1. Gather state (read-only)

- Do not edit code, start apps, or trigger jobs in this turn.
- Collect your own work, completed or running subagent/delegate reports, PR states, and CI results since the user's last message.
- Verify every number and status against the actual facts; note if you corrected an earlier claim.
- Distinguish:
  - **Action items (waiting on the user):** merges, product choices, approvals, irreversible writes, or credentials/access you lack. Never invent a call just to fill space.
  - **Work still running or you can do yourself:** summarize in one line, not as an action item.

## 2. Write the reply

Use plain, direct language with short sentences and no jargon. Describe what changed **for the user**, not internal mechanics. Omit commit hashes, file paths, and command strings unless needed to make a decision.

1. **Opening line:** One short sentence naming what waits on the user (or saying nothing waits on them).
2. **Visuals first:** Embed inline screenshots/videos or render an HTML preview for visible changes (never invent visuals; if a visible change has no screenshot yet, write "No screenshot yet" and describe what changed).
3. **What happened (under ~100 words excluding visuals):** One short bullet per requested item—what came of it, whether it is done, still running, blocked, or unchecked, and any bug caught and fixed along the way. Do not repeat details covered in the action items.
4. **Action items (decidable from this reply alone):**
   - For a single call: state the call, your recommendation, what changes for users, the evidence behind it, and the risk.
   - For a shared call (e.g., multiple PRs ready to merge): state the call and overall recommendation once, then list each item **riskiest first** with its PR link, user-facing change, verification evidence, reviewer verdict, and risk (even when low).
   - For a choice between options: list every option with what it gains, what it costs, and your recommendation.
   - Never hide items behind a count ("4 PRs ready") without listing each one.
5. **One-line footer (optional):** What you are still running or can finish autonomously once unblocked.
