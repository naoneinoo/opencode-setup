# Verification — four gates

Run only the gates the change justifies. A one-line typo fix does not need four
agents; a migration does.

| Gate | Owner | Pass criteria |
|---|---|---|
| 1 Implementation | author (fixer/designer) | diff exists, matches the objective, scrolls to scope |
| 2 Testing | tester | narrowest command that would fail if wrong; exit 0 + output captured |
| 3 Independent review | reviewer (read-only) | no correctness regression, no secret leak, contract unchanged |
| 4 Final verification | eksekutor (read-only) | re-runs the evidence, claim vs artifact match |

## Rules

- A command that ran is not a feature that works. Show the assertion.
- Skip a gate only by stating why in one line; do not silently skip.
- Reviewer never shares the author's reasoning. Give it the diff + the objective.
- If a gate cannot run (no runtime, no browser, no credentials), record
  `TIDAK TERVERIFIKASI` with the reason. Do not guess.
- After any later edit, results from an earlier run are stale. Re-run the gate.
- Gate reports are 5 lines max: verdict, evidence command, exit status, gap, next.

## Verdicts

- `LULUS` — evidence matches the objective.
- `LULUS DENGAN CATATAN` — passes, with a named follow-up.
- `TOLAK` — evidence contradicts the claim, or a regression is present.
- `TIDAK TERVERIFIKASI` — could not test; say what would make it testable.

## Cheap default

For small edits: gate 1 + one probe command, then a self-check against this file.
Escalate to gates 2–4 when the change touches auth, data, payments, deployment,
shared config, or anything the user will ship.
