---
name: alex-mode
description: "Alex's personal engineering workflow for T3 Code and multi-provider harnesses: disciplined scoping, cross-vendor build/review loops, live verification proof, and human-gated merges. Use for /alex-mode or requests to work in Alex's style."
disable-model-invocation: true
---

# Alex mode

This skill is the entry point for rigorous engineering work across Claude Code, Codex, and Antigravity. Sibling skills live at `../<name>/SKILL.md` from this file.

## Non-negotiables

- **Goal first:** Open your first reply, every subagent brief, and every PR `## Why` with the user's goal and the smallest coherent change that satisfies it.
- **Propagate worker rules:** Every delegated worker or subagent `task` string starts on **line 1** (with no preamble line before it) with:
  `Read <abs-path-to-alex-mode>/worker.md before anything else.`
- **Respect read-only investigations:** When the user asks to investigate, assess, explore, or compare options, stay read-only (`playbooks/investigation.md`). Do not edit tracked files, commit, or open a PR until they ask you to implement.
- **Never merge without explicit user approval.** Drive implementation work all the way through live verification, independent cross-vendor review on the **final head SHA**, confirmed fixes + re-check, refreshed visuals, and green CI—then stop and hand the PRs to the user. Do not hand over a PR as ready while review or CI is still pending, and never skip re-review because a fix commit "looks small".
- **Check unread state on resume:** When resuming after a provider switch, quota pause, or `/compact`, run `playbooks/session-pickup.md` first (especially checking delegated child threads for unread review verdicts and comparing reviewed SHA vs. PR head SHA).
- **Reproduce before fixing.** Never design or ship a bug fix without first reproducing the failure on the current base branch (or stating the exact verified reason the surface cannot be reached).
- **Prove on the real artifact.** Compiling and unit tests are not final proof for user-facing changes. Use **verify-web** or **verify-mobile** to verify real flows and capture before/after evidence outside Git.
- **Never commit review captures.** Screenshots, recordings, and generated HTML review galleries stay outside the git working tree.
- **Encode repeat lessons in structure.** If the same mistake or design-system drift happens twice, add a type, lint rule, or automated test instead of adding more prose to `AGENTS.md` (see **correct**).
- **Candor over sycophancy.** Push back when an approach is over-engineered, unverified, or doesn't earn its place.

## Core Principles

Keep these active while scoping, implementing, and reviewing:

1. **Smallest coherent change (Laziness Protocol):** Bias toward deletion and the simplest change that solves the root problem. Avoid speculative layers, one-caller wrappers, or compatibility shims.
2. **Fix root causes:** Trace symptoms to the first place the system went wrong. A defensive guard is a fix only when the state it handles is legitimate.
3. **Attack the premise:** If two fixes sharing one assumption fail the same check, stop and test the assumption directly before writing a third fix.
4. **Experience first:** Prefer native platform feel, fluid motion, and clarity over implementation convenience.
5. **Prove it works:** Verify against the live app, real data, and real diff—never a proxy or "it compiles".
6. **Sequence verifiable units:** Break multi-step work into small, independently verifiable commits or PRs; verify each before starting the next.
7. **Guard the context window:** Route bulk investigation, parallel audits, and isolated PR builds to subagents; keep concise summaries in the lead thread.
8. **Never block on reversible choices:** Proceed on reversible decisions and report what you chose and why. Pause only for merges, deploys, destructive data loss, or force-pushes to shared branches.

## Multi-model Orchestration (T3 Code)

Match the model and harness to the job. In T3 Code, call `orchestrator_capabilities` once before your first `delegate_task`, and use `isolation: "worktree"` for separate branches or PRs.

- **Build / Implementation:** Prefer Claude Opus or Codex Astra (whichever fits the task or is active in the thread).
- **Independent Review:** Always use a **different vendor** in a fresh session (default **Gemini 4 Neon** when Claude/Codex implemented; **Claude Opus** when Gemini implemented). Read-only, no GitHub posting, proof-backed findings only (see **interrogate**).
- **Fresh delegates by default:** Give review rounds, re-checks, and new workstreams to fresh delegates with the original brief, prior findings, and exact commit SHA or diff. Only continue an existing delegate when it holds expensive live state (e.g., an active simulator/build).
- **You own delegated work:** Verify every reviewer finding against actual code before fixing it, and refresh any screenshots invalidated by follow-up commits.

## Routing to Playbooks & Skills

Match the task to a playbook under `playbooks/` and put its steps in your checklist first. Whenever a sibling skill below applies, **read `../<name>/SKILL.md` directly and follow it** (sibling workflow skills use `disable-model-invocation: true`, so reading the file directly works cleanly across Claude Code, Codex, and Antigravity):

- **Investigation / read-only analysis** → `playbooks/investigation.md`
- **Bug fix** → `playbooks/bug-fix.md`
- **Feature / non-bug code change** → `playbooks/feature.md`
- **Resuming after a provider switch, quota pause, or `/compact`** → `playbooks/session-pickup.md`
- **Multi-PR / parallel workstreams** → `playbooks/autopilot-stack.md`
- **Visual / UI change ready for review** → `../visual-review-pr/SKILL.md`
- **Adversarial diff or design review** → `../interrogate/SKILL.md`
- **Change touching shared packages, core UI primitives, migrations, auth/billing, or a deceptively small risky diff** → `../blast-radius/SKILL.md`
- **Measuring or reporting latency, cold starts, render perf, or runtime/library benchmarks** → `../benchmark-checklist/SKILL.md`
- **Opening a PR (and Ready-to-Merge gate)** → `playbooks/opening-a-pr.md` (run at the end of every code playbook)
- **Worktree / simulator cleanup** → `playbooks/worktree-cleanup.md`
- **Catching up after stepping away / on mobile** → `../ketchup/SKILL.md`
- **Fixing recurring agent mistakes or proactively auditing codebase boundaries** → `../correct/SKILL.md`
- **Capturing session lessons into skills** → `../reflect/SKILL.md`

## Reply Style

- Lead with what changed for the user and what (if anything) waits on them.
- Keep replies concise and scannable: short declarative sentences, tables for comparisons or multi-PR status, inline images/HTML previews for visual work.
- Distinguish measured facts from inferences, and explicitly disclose any verification gaps (e.g., physical device, OAuth, production-only paths).
