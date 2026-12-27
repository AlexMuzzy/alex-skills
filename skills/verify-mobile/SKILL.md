---
name: verify-mobile
description: "Verify mobile app behavior on iOS Simulator, Android Emulator, tablet/foldable, or paired Watch using bound device tools, project-local .agents/verify.md, and an uncommitted local credsFile. Use after implementing mobile changes, fixing bugs, or before opening a PR."
---

# Verify Mobile

Prove mobile changes on a real simulator or emulator, not just unit tests or typecheck. This skill is project-agnostic: repo-specific build, Metro, backend, seed, and route instructions live in `.agents/verify.md`, and local test credentials live outside Git in a `credsFile`.

## 1. Locate or bootstrap project setup

Look for the project verification doc in this order:
1. `./.agents/verify.md` in the current working tree
2. Main checkout's `.agents/verify.md` (via `git rev-parse --git-common-dir`, so isolated worktrees still find an uncommitted draft)

**If `.agents/verify.md` does not exist yet:**
1. Inspect the repository (`package.json`, mobile `AGENTS.md`, `app.config.*`, Expo/React Native scripts, dev/gallery screens, URL schemes, backend/DB seed scripts).
2. Ask the user only for what cannot be inferred (such as local test account credentials or required entitlement setup).
3. Draft `.agents/verify.md` as plain, schema-less markdown with **zero secrets**—only a pointer to `credsFile` (default `~/.config/agent-verify/<repo-name>.env`, resolved from the shared git root). Include:
   - Backend + DB seed + Metro/bundler startup commands and ports
   - iOS / Android build & install commands (and bundle/package IDs + deep-link scheme)
   - `credsFile` path and variable names
   - Dev/UI gallery routes (if any), key user journeys, and known platform gotchas
4. Run the flow once end-to-end to prove the doc works, then offer to commit `.agents/verify.md` (never `credsFile`).

## 2. Load local `credsFile` safely

- Resolve `<repo-name>` from the shared git common dir (`basename "$(cd "$(git rev-parse --git-common-dir)/.." && pwd)"`) so isolated worktrees resolve the exact same file.
- Read test credentials from the `credsFile` path named in `.agents/verify.md` (default `~/.config/agent-verify/<repo-name>.env`).
- Never commit `credsFile` or print passwords/tokens into chat, logs, or PR descriptions.

## 3. Launch and Doctor

1. **Native builds:** Check real build exit codes (`set -o pipefail`; never hide Xcode/Gradle failures behind a trailing `| grep`).
2. **Backend & Metro:** Start the local backend/DB (isolated when possible) and Metro/bundler pointing at the right checkout and env.
3. **Device binding (T3 Code):**
   - Call `device_list` and `device_open` for the target iOS Simulator / Android Emulator so the user can watch in the Device panel.
   - Use the bound `agent-device` command from `device_open` for all launches, relaunches, deep links, taps, text entry, alerts, screenshots, and recordings—never drive UI with raw `xcrun simctl` or `adb` when device tools are available.
   - Use `simctl` / `adb` only for builds, installs, port forwards, logs, and operations `agent-device` does not support.
4. **Doctor check:** Confirm the app connects to the intended local server/Metro bundle, signs in cleanly via `credsFile`, and loads without redboxes or unhandled rejections.

## 4. Drive real flows and capture states

- Always refresh UI snapshots before interacting after navigation or text input (stale element refs expire on re-render).
- Exercise both any dev/UI component gallery **and** real end-to-end user screens affected by the change.
- For visual or cross-platform UI changes, cover the affected matrix:
  - Platforms touched (iOS and/or Android; plus foldable/tablet/Watch when layout or companion features are affected)
  - Light and dark mode when colors, surfaces, or borders changed
  - Both **before** and **after** states for existing UI
  - Short screen recording when motion, transitions, or gestures matter

## 5. Save evidence outside Git

- Write screenshots and recordings outside the git working tree (for example `~/.t3/userdata/attachments/verify/<slug>/` or `/tmp/verify-<slug>/`). Never commit review captures.
- Label whether captures used fixture/seeded data or live data, and note any screens that could not be reached.

## 6. Clean up without deleting evidence

- Stop only Metro, local backend servers, or temporary DB instances started by this run; close temporary device sessions cleanly unless the user is actively inspecting them.
- Verify that captured screenshots/recordings still exist after teardown.
- Explicitly disclose verification gaps (e.g., physical device haptics, HealthKit/Watch hardware, IAP/billing sandbox, OAuth, or untested screen sizes).
