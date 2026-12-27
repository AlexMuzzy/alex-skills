# alex-skills

Personal agent skills designed for multi-provider workflows (Claude Code, Codex, and Antigravity), especially inside [T3 Code](https://t3.codes) with cross-model delegation (`delegate_task`), git worktrees, and live web/mobile device verification.

All skills here are **project-agnostic**. App-specific setup, launch commands, and routes live inside each project's own `.agents/verify.md` (no secrets), while local credentials live outside Git in a `credsFile` (for example `~/.config/agent-verify/<repo>.env`).

## Install

Clone once and symlink globally across Claude Code, Codex, and Antigravity:

```bash
git clone https://github.com/AlexMuzzy/alex-skills.git ~/dev/alex-skills
cd ~/dev/alex-skills
./install.sh
```

`install.sh` links each `skills/<name>/` directory into:

- `~/.claude/skills/<name>` (Claude Code)
- `~/.agents/skills/<name>` (Codex / Agent Skills)
- `~/.gemini/config/skills/<name>` (Antigravity)

It also links the thin opt-in router rule [`rules/alex-skills-router.md`](./rules/alex-skills-router.md) into:

- `~/.claude/rules/alex-skills-router.md` (Claude Code)
- `~/.gemini/config/GEMINI.md` (Antigravity)
- `~/.codex/AGENTS.md` (Codex — only when absent or empty)

This keeps manual skills strictly opt-in while ensuring `$alex-mode` and `/alex-mode` (and sibling skills) resolve cleanly from disk across every harness, repo, worktree, `/compact`, and provider switch. Existing non-empty, non-symlink files are never overwritten.

To preview or remove links:

```bash
./install.sh --dry-run
./install.sh --uninstall
```

## Skills

| Skill | Invocation | Purpose |
|---|---|---|
| [`alex-mode`](./skills/alex-mode/SKILL.md) | Manual (`/alex-mode` or `$alex-mode`) | Personal router, core principles, `worker.md` delegate rules, and playbooks (`investigation`, `bug-fix`, `feature`, `session-pickup`, `autopilot-stack`, `opening-a-pr`, `worktree-cleanup`). |
| [`verify-web`](./skills/verify-web/SKILL.md) | Auto / Manual | Abstract web verification lifecycle: read or bootstrap `.agents/verify.md`, load local `credsFile`, launch, doctor, drive real flows, capture evidence outside Git, tear down cleanly. |
| [`verify-mobile`](./skills/verify-mobile/SKILL.md) | Auto / Manual | Abstract iOS/Android/Watch device verification lifecycle using bound device tools, `.agents/verify.md`, and local `credsFile`. |
| [`visual-review-pr`](./skills/visual-review-pr/SKILL.md) | Manual (`/visual-review-pr`) | End-to-end visual proof and independent cross-model PR review: before/after captures, tabbed dark-mode-safe HTML comparison, fresh cross-vendor code review, and screenshot refresh after fixes. |
| [`interrogate`](./skills/interrogate/SKILL.md) | Manual (`/interrogate`) | Adversarial cross-model review where only findings proven by a failing command or repro survive. |
| [`blast-radius`](./skills/blast-radius/SKILL.md) | Manual (`/blast-radius`) | Uncover indirect breakage beyond grep and prove load-bearing safety assumptions by running real code. |
| [`benchmark-checklist`](./skills/benchmark-checklist/SKILL.md) | Manual (`/benchmark-checklist`) | 7-point verification gate before trusting or reporting latency, cold-start, or speedup numbers. |
| [`ketchup`](./skills/ketchup/SKILL.md) | Manual (`/ketchup`) | Plain-language catch-up on what changed since your last message, inline visuals first, with every pending call decidable from the reply alone. |
| [`correct`](./skills/correct/SKILL.md) | Manual (`/correct`) | Turn repeated agent mistakes or proactive boundary audits (`/correct audit`) into durable repo guardrails: architecture, types, lint, test, then docs last. |
| [`reflect`](./skills/reflect/SKILL.md) | Manual (`/reflect`) | Mine the active session for durable lessons and propose concrete edits to existing skills. |

## Project verification pattern (`.agents/verify.md` + `credsFile`)

Skills in this repo never hardcode project names, ports, or test accounts. Instead:

1. **`.agents/verify.md` (in each project repo, safe to commit):** Schema-less markdown written by an agent once it has inspected how the project builds, seeds, runs, and navigates. Because it holds no secrets and lives in Git, every worktree and collaborator gets it automatically.
2. **`credsFile` (machine-local, never committed):** A small file outside Git (default `~/.config/agent-verify/<repo-name>.env`, resolved from the shared git root so worktrees find it too) containing local test account credentials or tokens.

If `.agents/verify.md` does not exist yet in a project, `verify-web` and `verify-mobile` inspect the repository, verify the flow once, and draft it for you to commit.

## Attribution

Several workflows and principles (`alex-mode`, `worker.md`, `interrogate`, `ketchup`, `correct`, `reflect`, and the playbooks) are adapted for T3 Code and multi-provider harnesses from Lauren Tan's (`@poteto`) MIT-licensed [`pstack`](https://github.com/cursor/plugins/tree/main/pstack).

## License

MIT
