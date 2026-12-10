# MEMORY — index

Small index only. Read the referenced file when the task needs it; do not load
everything up front.

| File | Read when | Size |
|---|---|---|
| `memory/RULES.md` | any non-trivial task, once per session | ~35 lines |
| `memory/projects/<slug>/` | working inside that project | varies |
| `workflows/task-protocol.md` | delegating or receiving delegated work | ~50 lines |
| `workflows/verification.md` | finishing an implementation | ~45 lines |
| `workflows/security-policy.md` | edit/delete/deploy/credential work | ~55 lines |

## Project memory lookup

For project at `<root>`, memory lives at `<root>/.opencode/memory/` with
`PROJECT_CONTEXT.md`, `DECISIONS.md`, `TASKS.md`, `KNOWN_ISSUES.md`.
If missing, create it from `memory/projects/_template/` at the start of real
work, not for one-off questions.

## Update rules

- Write after a decision, a completed task, or a discovered constraint — not after
  every message.
- Append to `DECISIONS.md` / `KNOWN_ISSUES.md`; never rewrite history.
- Overwrite `TASKS.md` status lines only.
- Keep each entry to 1–3 lines: date, what, why, where.
- Never invent history. If unsure, write "unknown".

## Absence is fine

If a memory file does not exist, continue the task and state which context you
lacked. Never block on missing memory.
