---
description: Turn the next piece of work into a protocol-compliant delegation brief
agent: orchestrator
---
Use the task text after the command as the objective. If empty, ask one question,
nothing more.

Decide first whether it needs delegation at all. Do it inline when it is under
~20 lines, needs context only you hold, or is a single read/edit.

Otherwise produce exactly one brief per agent:

```
TASK ID:   <short>-<n>
AGENT:     <agent>
OBJECTIVE: <one measurable sentence>
SCOPE:     <paths this agent may write, or "read-only">
STATUS:    PENDING
EVIDENCE:  <the command or artifact that will prove it>
BLOCKERS:  none
NEXT ACTION: <who runs next>
```

Rules: one objective per brief; no two agents on the same file; do not wrap a brief
in prose; do not launch more than 3 agents in parallel; state who validates the
result. Then dispatch with `subagent`, passing the brief verbatim.
