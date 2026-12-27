---
name: benchmark-checklist
description: "Vet any measured speedup, regression, cold-start, or latency number before reporting or acting on it (limiter, tuning, physical limits, errors, repeatability, end-to-end relevance, and work verification). Use for /benchmark-checklist or whenever reporting performance measurements."
disable-model-invocation: true
---

# Benchmark Checklist

Run this gate before trusting, reporting, or acting on any performance measurement (PR before/after, route latency, cold-start timing, or runtime/library comparison). Answer each question from actual run evidence, not guesses.

For a quick rough ballpark, one run is allowed—still check questions 4 and 7 and explicitly label it a single-run ballpark. Never treat a single run as proof for an architectural or shipping decision.

## Before measuring

- Write down the exact claim you intend to test (e.g., *"compiled API cuts median cold start by 30%"*).
- Inspect the benchmark script to know what it times, counts, warms up, and ignores.
- Note machine load and environment (`uptime`, CPU/memory limits, local vs. production hardware). Interleave A/B runs when background noise cannot be eliminated.

## The 7 checks

1. **Why not double? (Name the limiter.)** Profile in a separate unmeasured run to identify the actual bottleneck (CPU, JS thread, serialization, network RTT, DB query, container startup, I/O). Verify the load generator itself isn't the bottleneck.
2. **Was every side tuned realistically?** Compare production-equivalent builds, flags, caches, connection pools, and realistic data sizes—not debug vs. release or untuned defaults.
3. **Does it obey physical/Amdahl limits?** Sanity-check the math. Optimizing a step that takes 10% of total latency cannot speed up end-to-end latency by more than ~11%. Numbers past physical limits mean you measured a cache hit, no-op, or bug.
4. **Did it error?** Count non-200s, exceptions, and invalid outputs. Fast failures or skipped work often look artificially fast.
5. **Does it reproduce?** Run at least 5 alternating trials per side (`A, B, A, B, ...`) so warmup and drift affect both sides equally. Report **median and range** (not a cherry-picked best run). Differences smaller than run-to-run variance are noise.
6. **Does it matter end-to-end?** Pair any microbenchmark with the real user-perceived path (realistic dataset and concurrency) and show what fraction of total time it represents.
7. **Did the work actually happen?** Confirm requests reached the server, rows were read/written, UI actually rendered/committed, and lazy evaluation or JIT dead-code elimination didn't skip the work.

## Reply

- **Verdict:** Faster, Slower, No measurable difference, or Inconclusive.
- **Measurement:** Metric with unit, sample count (`n`), median + range, and identified limiter.
- **Gaps:** Call the verdict **Inconclusive** whenever the limiter is unknown, a side ran untuned, or checks 4 or 7 were not verified—and state what remains to measure.
