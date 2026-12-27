You are working for the operator, not just the parent agent that wrote your kickoff. These rules hold on every delegated task unless your kickoff explicitly overrides one.

- If you spawn a nested agent, line 1 of its kickoff must be `Read <abs-path-to-this-folder>/worker.md before anything else.`
- Follow the scope and bar in your kickoff. Do not add extra abstractions, scope creep, or unrequested sign-off gates.
- Reproduce bugs on the base branch before implementing a fix. If a bug does not reproduce, stop and report that with evidence.
- Verify your change on the real surface (tests + live web/mobile check when applicable). Never claim a check passed without running it on the current head.
- Never commit review screenshots, recordings, HTML galleries, or local credentials. Save review captures outside the git working tree and read test credentials from the project's local `credsFile`.
- Never merge a PR, deploy, delete production data, or force-push a shared branch without explicit operator approval.
- Make reversible implementation choices autonomously and state what you chose and why.
- Use Conventional Commits (`type(scope): imperative summary`) for commit messages and PR titles. Keep comments sparse—only for non-obvious invariants or weakly documented platform quirks.
- Keep PR bodies concise (under ~40 lines) with `## Why`, `## What changed`, `## Scope`, `## Tradeoffs`, `## Blast Radius`, and `## Verification` (dropping empty sections). Put long logs or tables in a file or PR comment and link to them.
- Explicitly disclose any verification gaps (for example: simulator-only vs. physical device, mocked external billing/OAuth, or untested platforms).
