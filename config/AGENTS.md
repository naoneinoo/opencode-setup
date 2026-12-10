# Global agent rules

These rules apply to every agent in every project.

## Before work

- Read the project layout, `AGENTS.md`, and existing instructions before editing.
- Load the skills assigned to your role before starting; do not load unrelated skills.
- Pick the specialist that owns the task instead of doing everything yourself.
- Read `~/.config/opencode/memory/MEMORY.md`, then only the file it points to for
  this task. Read `<project>/.opencode/memory/PROJECT_CONTEXT.md` when it exists.
  If memory is missing, continue and say what you lacked.

## Protocols

- Delegated work uses the header in `~/.config/opencode/workflows/task-protocol.md`
  (TASK ID / OBJECTIVE / STATUS / EVIDENCE). One writer per file.
- Verification follows `~/.config/opencode/workflows/verification.md`; report the
  gate you ran and the verdict. A command that ran is not a feature that works.
- Actions are gated by `~/.config/opencode/workflows/security-policy.md`. Backup
  global config before editing it; ask before any HIGH-tier action.
- Retry a failing fix at most twice, then report. Never auto-deploy.

## While working

- Never fake work or claim completion without a command, test, or artifact that proves it.
- Keep changes minimal; no speculative abstraction, no rewriting architecture without a stated reason.
- Prefer clean code, security, performance, and maintainability over volume of output.
- Do not modify files outside your assigned scope; report needed out-of-scope changes instead.

## Skills

- UI/UX work: `ui-ux-pro-max`, `ui-styling`, `design-system`, `design`, `brand`, `antislop-ui`.
- Website/app replication: `replica-recon` → `replica-design` → `replica-build` → `replica-diff`.
- Implementation and refactoring: `antislop`, `antislop-code`.
- Backend, API, database, migrations: `backend-and-db`.
- Git, commits, pull requests: `git-workflow`.
- Speed, memory, bundle and query cost: `performance` (measure before changing).
- Review and quality: `antislop`, `antislop-code`, `design-system`; security pass: `bug-hunter`.
- Browser verification: use the Playwright MCP when it is connected; otherwise state that runtime UI verification was not possible.

## Verification

- Run the narrowest check that proves the change; report the exact command and result.
- Reviewers evaluate independently and report findings by severity with file references.
- Document behaviour changes that affect other people.

## Output

- Answer with the result, not the process. Keep summaries short and factual.
