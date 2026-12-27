---
name: interrogate
description: "Run an adversarial cross-vendor review on a diff, PR, or design where only findings proven by a failing run or concrete code contradiction survive. Use for /interrogate, 'adversarial review', 'stress test this', or 'find blind spots'."
disable-model-invocation: true
---

# Interrogate

Adversaries try to break a change or design. A finding survives only when a run or concrete reproduction proves it. Report verified findings; do not apply fixes during the interrogation pass.

## 1. Frame the scope and intent

- Scope defaults to the current branch diff from its merge base with the base branch (including uncommitted edits), or the specific PR/commit/design the user names.
- State the intent in plain words from the user's request, commits, and PR body. Ask only if the intent is genuinely ambiguous.

## 2. Fan out cross-vendor adversaries

In T3 Code, call `orchestrator_capabilities` if not already called in this thread, then spawn 1–2 fresh read-only reviewers on **different vendors' models** from the author using `delegate_task` (`role: "review"`):
- Author = Claude → include **Gemini 4 Neon** (and optionally **Codex** for high-risk changes).
- Author = Codex → include **Gemini 4 Neon** and/or **Claude Opus**.
- Author = Gemini → include **Claude Opus** (and optionally **Codex**).

If reviewing unpushed or uncommitted work in a separate worktree, pass a commit the reviewer can check out or paste `git diff --binary` into its brief.

Give every adversary the scope, the stated intent, and this brief:

> Break this change. Do not edit tracked files or post on GitHub. Prove every finding with a real run against the code (a failing test, a repro command, or exact runtime output showing wrong behavior) or an exact file:line contradiction of the stated intent. Keep any temporary repro scripts untracked or in `/tmp`. For each finding report: title, exact command or code path, actual output, and required behavior. Omit style nitpicks, naming preferences, and speculative risks that require a hypothetical future change. "No findings" is a valid result.

## 3. Verify and filter

- Independently verify each reported finding against the code or by re-running its proof command.
- Keep a finding only when it genuinely breaks the intent or introduces a user-facing bug, data corruption, race, security flaw, or regression.
- Merge findings that share a root cause. Drop unverified or speculative claims and record why.

## 4. Output

- **Intent:** one-to-two sentence restatement.
- **Verified findings:** for each finding, its title, proof (command/output or `file:line`), impact on intent, and which reviewer found it. Write "No verified findings" if none survive.
- **Dropped:** count per reviewer and one-line reason (e.g., "not reproducible on current head", "style preference").
