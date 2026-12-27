---
name: blast-radius
description: "Find what a change could break beyond the diff before it ships, and prove the load-bearing safety assumptions by running real code instead of writing an unverified narrative. Use for /blast-radius, 'what could this break', or reviewing a deceptively small risky diff."
disable-model-invocation: true
---

# Blast Radius

Find what a change breaks outside the edited files before it ships. Listing callers from grep is not the job—the job is uncovering subtle breakage grep misses and proving safety by running real code.

## Don't trust an unverified writeup

A plausible-sounding blast-radius essay is worthless on its own. Identify the 1–2 load-bearing facts that the change's safety actually depends on, and push each one as far down this certainty ladder as is cheap—reporting explicitly where you stopped:

1. **Asserted:** you said so (not sufficient).
2. **Cited:** pointed to an exact `file:line` or library source.
3. **Traced:** walked the failure path step-by-step and showed it cannot trigger.
4. **Executed:** ran a targeted test or script importing the real code that fails loudly if the assumption is wrong.
5. **Reproduced live:** verified in the running app/service.

## Steps

1. **Read the full change:** Inspect the diff, commits, and PR context—including symbols added, altered, or removed, and implicit behavioral changes (ordering, caching, nullability, timing, migrations, platform differences).
2. **Map indirect dependents beyond direct callers:** Check shared types/schemas, re-exports, serialization/cache keys, DB columns/migrations, deep links, event/hook listeners, cross-platform consumers (web/iOS/Android/Watch), and build/patch/config consumers.
3. **Isolate the load-bearing assumptions:** Name the 1–3 concrete facts that must hold for this diff to be safe (e.g., *"existing cached records deserialize cleanly without the removed field"* or *"all callers already handle `undefined`"*).
4. **Prove each assumption by running code:** Write and run a small temporary probe/test (kept untracked or in `/tmp`, or promoted to a real regression test if valuable) that exercises the real code path and fails loudly if broken.
5. **Clean up temporary probes** before finishing, unless keeping a regression test in the PR.

## Reply

- **Summary verdict:** Safe, Risk found, or Inconclusive.
- **Load-bearing assumptions:** Table with each assumption, certainty level reached (1–5), exact command/evidence run, and result.
- **Hidden breakage or follow-ups:** Concrete failures proven by a run, plus any unverified surfaces disclosed explicitly.
