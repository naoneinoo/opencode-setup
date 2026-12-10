---
name: performance
description: "Performance engineering: measure a baseline, find the real bottleneck, fix it, and prove the improvement. Use when something is slow, when optimizing queries, bundles, startup time, or memory, or when auditing dependency weight."
---

# Performance

The order is fixed: **measure → locate → change one thing → measure again**.
Nobody gets to skip step one. A "faster" change without a before/after number is
a guess.

## 1. Establish a baseline

State the metric and the method:

- Metric: p50/p95 latency, requests/sec, cold start ms, bundle KB, memory MB,
  query ms, frames dropped.
- Method: the exact command, the dataset size, the machine. Termux on a phone
  is not a server; say so in any report.
- Repeat 3 runs, record the spread. A 5% win inside a 20% spread is noise.

## 2. Locate

Do not optimize by inspection. Measure.

| Target | How |
|---|---|
| SQL | `EXPLAIN QUERY PLAN` (SQLite) / `EXPLAIN (ANALYZE, BUFFERS)` (PG). Look for full scans and temp B-trees. |
| Python | `python3 -m cProfile -s cumtime script.py`; `time.perf_counter()` around suspect blocks |
| Node | `node --cpu-prof app.js`, then inspect the `.cpuprofile`; `process.hrtime.bigint()` |
| HTTP / API | time each hop; log timing server-side per handler |
| Frontend bundle | `npx vite-bundle-visualizer` / `npx source-map-explorer` |
| Web page load | Lighthouse or Playwright timing; measure LCP/INP/CLS, not "feels slow" |
| Memory | `tracemalloc` (Python), `--inspect` heap snapshots (Node) |

Rank by **cost × frequency**. A 200 ms call on every request beats a 2 s call
on a monthly report.

## 3. The usual suspects, in order

1. **N+1 queries.** Loop containing a query. Batch or join.
2. **Missing index** on a filter/join column. Add it, re-run the plan.
3. **Unbounded data.** `SELECT *` over the whole table, rendering 10k rows, no
   pagination. Cap it.
4. **Serial awaits** where the calls are independent — `Promise.all` /
   `asyncio.gather`, unless there is a rate limit or ordering requirement.
5. **Repeated work in a loop.** Hoist the invariant, cache the parse.
6. **Over-fetching over the network.** Select the fields you render; compress.
7. **Dependency weight.** A 300 KB library for one date format. Check before
   adding: `npx packagephobia`, `npm ls`, `pip show`.
8. **Sync I/O on a hot path.** File reads and subprocess calls inside request
   handlers.
9. **Premature abstraction.** Layers that copy data between objects for nothing.

## 4. Change one thing

- One change per measurement. Two changes and you cannot attribute the win.
- Keep the old path behind a flag only if rollback is genuinely needed; otherwise
  delete it. Dead "fast path" code is a maintenance tax.
- Do not trade correctness for speed: no caching of authorization results across
  users, no stale data without an explicit TTL and a stated staleness budget.

## 5. Prove it

Report in this exact shape:

```
BEFORE  <metric> = <value>   (<command>, 3 runs: a/b/c)
CHANGE  <one sentence>
AFTER   <metric> = <value>   (<command>, 3 runs: a/b/c)
DELTA   <abs + %>
GAP     <what this does not cover>
```

If the delta is inside the noise, say "no measurable improvement" and revert.
That is a valid, useful result.

## Budgets

Set numbers before optimizing, otherwise the work never ends:

- API p95 < 200 ms for simple reads on local data.
- Page LCP < 2.5 s on a mid-range device; bundle initial JS < 200 KB gzipped.
- Cold start < 1 s for scripts; < 3 s for dev servers.
- No query over 100 ms without a written reason.

Stop when the budget is met. Further work is a new task with a new reason.
