---
name: verify-web
description: "Verify web application behavior against a running local app using project-local .agents/verify.md and an uncommitted local credsFile. Use after implementing web features, fixing web bugs, or before opening a PR."
---

# Verify Web

Prove web changes against the real running app, not proxies or "it compiles". This skill is project-agnostic: app-specific launch commands, routes, and flows live in the repository's `.agents/verify.md`, and local test credentials live outside Git in a `credsFile`.

## 1. Locate or bootstrap project setup

Look for the project verification doc in this order:
1. `./.agents/verify.md` in the current working tree
2. Main checkout's `.agents/verify.md` (via `git rev-parse --git-common-dir`, so isolated worktrees still find an uncommitted draft)

**If `.agents/verify.md` does not exist yet:**
1. Inspect the repository (`package.json`, `README.md`, `AGENTS.md`, dev/seed scripts, framework routes, auth setup) to learn how the app starts, seeds, and logs in.
2. Ask the user only for facts that cannot be observed from code (such as local test credentials).
3. Draft `.agents/verify.md` as plain, schema-less markdown with **zero secrets**—only a pointer to `credsFile` (default `~/.config/agent-verify/<repo-name>.env`, where `<repo-name>` comes from the shared git root). Include:
   - How to start/stop the backend and web app
   - Readiness check (not just port open—usable app state)
   - `credsFile` path and expected variable names (never actual passwords)
   - Key routes, core user journeys, and known gotchas
4. Run the verification once end-to-end to prove the doc works, then offer to commit `.agents/verify.md` (never `credsFile`).

## 2. Load local `credsFile` safely

- Resolve `<repo-name>` from the shared git common dir (`basename "$(cd "$(git rev-parse --git-common-dir)/.." && pwd)"`) so worktrees share one `credsFile`.
- Read credentials from the `credsFile` path named in `.agents/verify.md` (default `~/.config/agent-verify/<repo-name>.env`).
- If `credsFile` is missing and auth is needed, tell the user the exact path and variable names to populate (or create a throwaway local account if the app supports local signup/seeding).
- **Never** commit `credsFile`, inline secret values into `.agents/verify.md`, or paste passwords/tokens into chat or PR bodies.

## 3. Launch and Doctor

1. Start the app using the command in `.agents/verify.md` (prefer an isolated port or throwaway local DB when available so you do not disturb the user's session).
2. Run a quick doctor check before driving:
   - App responds with HTTP 200 and renders expected UI (not a build/compile error overlay)
   - Connected to the intended backend/branch
   - Auth works cleanly (redirected away from login page)

## 4. Drive real flows and inspect

- Use the browser automation tool available in the current session (in T3 Code, prefer `preview_*` when browser work is requested; otherwise Playwright/CLI harness). Prefer semantic/accessibility locators over coordinates.
- Exercise the actual user path end-to-end (navigation, form submission, dialogs, state persistence across reload), not test-only setters.
- Check:
  - Browser console errors and unhandled promise rejections
  - Failed network/API requests
  - Real side effects (persisted state, DB/API updates) alongside visible UI
  - Relevant responsive viewports and light/dark themes when UI changed

## 5. Capture evidence outside Git

- Save screenshots and traces outside the git working tree (for example `~/.t3/userdata/attachments/verify/<slug>/` or `/tmp/verify-<slug>/`). Never commit review captures to the repository.
- Capture both **before** (on base branch or pre-fix state) and **after** for existing UI changes.

## 6. Clean up without deleting evidence

- Stop only servers/processes you started in this run (track PIDs or background task IDs; never `pkill` unrelated processes).
- Confirm captured screenshots still exist after teardown.
- Report exact routes/flows verified, pass/fail results, artifact paths, and any explicit gaps (e.g., OAuth providers or production-only paths not tested locally).
