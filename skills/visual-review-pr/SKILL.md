---
name: visual-review-pr
description: "Run an end-to-end visual and independent cross-vendor PR review: capture before/after states, render a tabbed dark-mode-safe HTML comparison, run a fresh cross-model code review, fix verified findings, and refresh invalidated screenshots. Use for /visual-review-pr."
disable-model-invocation: true
---

# Visual Review PR

Turn UI and cross-platform PRs into a deterministic, reviewable handoff with real visual proof and an independent cross-vendor code review.

## 1. Establish scope and capture baseline

- Identify the PR(s), branches, and every user-facing screen, state, and interaction affected.
- If modifying existing UI and no baseline captures exist yet, capture **before** screenshots first (from the base branch or pre-change build) via **verify-mobile** or **verify-web**.
- Save all captures outside the git working tree (for example `~/.t3/userdata/attachments/visual-review/<slug>/`). Never commit screenshots, recordings, or HTML review pages to Git.

## 2. Capture current implementation

- Drive the current branch using **verify-mobile** (iOS/Android, light/dark, relevant form factors) or **verify-web** (desktop/mobile viewports, light/dark).
- Capture every changed screen, interactive state (empty, loading, error, populated, open sheet/dialog), and a short recording when motion/gestures matter.
- Confirm every file exists and visually inspect key captures so blank, broken, or wrong-branch screenshots are caught immediately.

## 3. Run an independent cross-vendor review

- Spawn a fresh reviewer on a **different vendor's model** via `delegate_task` following **interrogate** (`../interrogate/SKILL.md`):
  - If Claude or Codex built the PR → default reviewer is **Gemini 4 Neon**.
  - If Gemini built the PR → default reviewer is **Claude Opus**.
- For multi-PR stacks, spawn one independent reviewer per PR in parallel so each stays focused.
- Reviewer rules: read-only, do not edit code, do not post on GitHub, report only findings backed by code evidence or a failing run.

## 4. Verify findings, fix real issues, refresh captures

- Check every reported finding against the actual code before acting. Drop false positives and note why.
- Fix confirmed issues, add regression tests where practical, and re-run tests, typecheck, and lint/format checks.
- **Screenshot freshness rule:** If a fix changes any visible behavior or UI state, **re-capture the affected screenshots** before rendering the final preview. Never present pre-fix screenshots as current proof.

## 5. Render a tabbed HTML comparison preview

- Generate a single self-contained HTML review file outside Git (e.g. `/tmp/visual-review-<slug>/index.html`):
  - One tab per PR or feature area
  - Clear side-by-side **Before / After** pairs (and Light / Dark or iOS / Android toggles where relevant)
  - Use absolute local file paths for images, unresized
  - **Check both light and dark mode contrast** on the review page itself (especially active tab states and labels)
  - Include a compact summary banner noting whether captures use fixture/seeded data and any verification gaps
- Show the review page inline using T3 Code's `html_preview` followed by `html_render` (never start a local HTTP server just to preview it).

## 6. Update PR and stop before merge

- Update the PR description with verification results, reviewer outcome, and explicit verification gaps (if PR screenshot attachment upload is unavailable, report that clearly and keep files outside Git).
- **Do not merge without explicit user approval.** Present the rendered preview, a concise table of reviewer findings (fixed vs. dismissed), CI status, and any open decisions.
