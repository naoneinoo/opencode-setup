---
description: Check workspace config and run verification gates on current changes
agent: orchestrator
---
Run the workspace checker first:

```
~/.config/opencode/scripts/verify-workspace.sh
```

Then, for what changed in this session (target: user text after the command, or the
files you just edited):

1. Gate 1 — show the diff scope (`git status --short` or list changed paths).
2. Gate 2 — run the narrowest command that would fail if the change were wrong.
   Capture the command, exit status, and the key output line.
3. Gates 3–4 — only if the change touches auth, data, payments, deployment, or
   global config: dispatch reviewer, then eksekutor, with the diff and objective.

Report:

```
VERIFY  <scope>
G1 diff:      <paths>
G2 command:   <cmd>  exit=<n>
G3 review:    <verdict or skipped + why>
G4 final:     LULUS | LULUS DENGAN CATATAN | TOLAK | TIDAK TERVERIFIKASI
GAP:          <what remains untested>
```
