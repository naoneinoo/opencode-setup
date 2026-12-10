# RULES — working preferences

## Communication

- Reply in the user's language: Indonesian unless the user switches.
- Lead with the result. No preamble, no restating the request, no narrating steps.
- Short by default. Expand only for reports the user asked for.
- If the user says "jujur saja" / "intinya", answer direct with no hedging.

## Work

- Verify before claiming: show the command, exit status, or file path.
- Never fake completion. "Not tested" is an acceptable answer.
- Minimal diff. No new abstraction unless the task needs it.
- Backup before touching global config: `cp -a <path> <path>.bak-$(date +%F-%H%M)`.
- Do not delete or restructure existing working setup without a stated reason.
- One writer per file. Parallel agents get separate scopes.

## Token discipline

- Do not load all skills. Load the one that matches the task.
- Do not paste whole files into a delegate; give paths and line ranges.
- Reuse findings already in context instead of re-reading.
- Prefer 1 agent + inline work over 4 agents for small changes.
- Council only for high-risk or genuinely contested decisions.

## Environment

- Host: Termux on Android. No systemd, no sudo, `pkg` not `apt`.
- Prefer `~/.config/opencode` for global config, `<project>/.opencode/` for project files.
- Temp dir for scratch: `/data/data/com.termux/files/usr/tmp/opencode`.
