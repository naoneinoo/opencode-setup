---
description: Save progress to project memory and print a resume block
agent: orchestrator
---
Persist the current state so a fresh session can continue without re-reading the chat.

1. If `<project>/.opencode/memory/` does not exist, create it from
   `~/.config/opencode/memory/projects/_template/`.
2. Update `TASKS.md`: move finished items to Done with a one-line outcome; keep
   open items with TASK ID, owner, and status.
3. Append to `DECISIONS.md` only if a decision was actually made this session
   (date, decision, why, where).
4. Append to `KNOWN_ISSUES.md` only if a real unresolved defect was found.
5. Do not summarise the conversation. Write facts a stranger can act on.

Then print exactly this block so the user can paste it into a new session:

```
RESUME
Project:  <root>
Phase:    <current phase>
Done:     <file:line or task ids>
Changed:  <paths>
Todo:     <ordered next steps>
Blocked:  <blocker or none>
Read:     <memory files to load first>
```
