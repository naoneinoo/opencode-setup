# Task protocol

Every delegated unit of work carries this header. The parent fills it; the child
copies it into its first reply with STATUS: RUNNING.

```
TASK ID:   <parent-short>-<n>          e.g. ws-3
AGENT:     <agent name>
OBJECTIVE: <one sentence, measurable>
STATUS:    PENDING | RUNNING | BLOCKED | REVIEW | COMPLETED | FAILED
FILES CHANGED: <paths, or "none">
EVIDENCE:  <command + exit status, or file:line, or "none">
BLOCKERS:  <what stops progress, or "none">
NEXT ACTION: <who does what next>
```

## Lifecycle

PENDING → RUNNING → (REVIEW) → COMPLETED, or BLOCKED / FAILED with a reason.

- Parent sets PENDING, child sets RUNNING then COMPLETED/FAILED.
- REVIEW is set by the child when its output needs independent checking.
- FAILED requires BLOCKERS filled and a proposed retry scope.

## Delegation rules

- Objective must fit in one sentence. If it needs "and", split the task.
- State the write scope explicitly ("only `src/auth/*`, do not touch tests").
- Two agents must never edit the same file. If overlap is unavoidable, sequence them.
- The child returns: header + result summary + evidence. No file dumps, no
  restating the brief.
- Parent is responsible for the final answer; a child summary is a claim until
  the parent reads the artifact.

## Status reporting to the user

One line per batch of dispatches: what launched, who owns validation.
On completion: merged result + what was verified + what was not.

## Failure handling

1. Identify cause from the child's BLOCKERS + evidence.
2. Reassign to the agent that owns that scope, or fix inline if trivial.
3. Retry the same task at most 2 times. After 2 failures, stop and report.
4. Never loop a workflow that keeps failing. Never auto-deploy.
