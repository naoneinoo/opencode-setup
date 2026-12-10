---
description: Run a substantial development task through the full plan → implement → verify loop
agent: orchestrator
---
Target: the user text after this command, or the current task in this session.

Follow the nine steps in order. Do not skip step 1 or step 8.

1. **Understand** — restate the requirement in one sentence, list what is
   ambiguous. If an ambiguity changes the design, ask one question and stop;
   otherwise state the assumption and continue.
2. **Inspect** — read the project layout, `AGENTS.md`,
   `<project>/.opencode/memory/PROJECT_CONTEXT.md`, and only the files the change
   touches. Do not read the whole repo.
3. **Locate** — name the files and dependencies that must change. If you cannot
   name them, you are still in step 2.
4. **Plan** — 3 to 6 lines: what changes, in what order, what proves each step.
   Write it before editing.
5. **Delegate** — one lane per independent area. UI goes to `@designer`, bounded
   implementation to `@fixer`, discovery to `@explorer`, tests to `@tester`,
   review to `@reviewer`, security to `@reviewer` with `bug-hunter`. State each
   lane's scope and who validates it. Do the small well-understood edits yourself.
6. **Implement** — minimal diff. Load the skill for the domain you are touching
   (`backend-and-db`, `performance`, `git-workflow`, `antislop` for code).
7. **Test** — the narrowest command that fails when the change is wrong. Capture
   command, exit status, key output line.
8. **Review** — dispatch `@reviewer` with the diff and the objective. For auth,
   data, payment, or config changes also dispatch `@eksekutor` to re-prove the
   claim. Fix real findings; ignore style nits the project does not enforce.
9. **Report** — result first, then the change list, then the verification block,
   then remaining limitations. No process narration.

Report format:

```
DONE    <what now works>
CHANGED <file>: <one line each>
VERIFY  <command> exit=<n> → <result>
REVIEW  <verdict>
GAP     <what is still untested or unfinished>
```

If the task turns out to be trivial (a one-line fix, a typo), say so and skip to
step 7. Ceremony on a small task is waste.
