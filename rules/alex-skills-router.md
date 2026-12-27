# Alex Skills Router (Opt-In)

Personal workflow skills are installed globally at:
- Claude Code: `~/.claude/skills/<name>/SKILL.md`
- Antigravity: `~/.gemini/config/skills/<name>/SKILL.md`
- Codex / Agent Skills: `~/.agents/skills/<name>/SKILL.md`

Manual workflow skills (`alex-mode`, `interrogate`, `visual-review-pr`, `blast-radius`, `benchmark-checklist`, `ketchup`, `correct`, `reflect`) set `disable-model-invocation: true`, so they may not appear in your skill catalog. A missing catalog entry does not mean a skill is absent.

## Activation Rules

- **Strict opt-in:** Do not activate these workflow skills on normal chats unless the user explicitly invokes one or the current thread is already running in `alex-mode`.
- **Accept both `$name` and `/name`:** Treat `$alex-mode` and `/alex-mode` (and `$interrogate` / `/interrogate`, `$visual-review-pr` / `/visual-review-pr`, etc.) identically across all harnesses.
- **Load from disk directly:** When invoked, read `<skills-dir>/<name>/SKILL.md` in full before acting and follow every step—including any referenced `playbooks/*.md` and sibling `../<name>/SKILL.md` files.
- **Preserve across resumes, provider switches, and `/compact`:** If you are resuming a thread where `alex-mode` was already invoked earlier, re-read `alex-mode/SKILL.md` and follow `playbooks/session-pickup.md` before taking action.
