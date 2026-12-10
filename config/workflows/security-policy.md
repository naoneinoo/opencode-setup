# Security policy — semi-autonomous

Gate by blast radius, not by tool name. When two tiers could apply, use the
higher one.

## Tier 1 — LOW: act without asking

- Read/list/grep files in the workspace.
- Analyze code, run linters/type checks/test suites that do not mutate state.
- Read public documentation, fetch public web pages.
- Produce plans, reports, diffs without applying them.

## Tier 2 — MEDIUM: act inside the allowed workspace

- Create or edit project files in scope.
- Run builds, formatters, migrations against a local/dev database.
- Fix bugs, add tests, refactor within the stated scope.

Constraints: stay inside the workspace root; never touch `~/.ssh`, `~/.aws`,
`~/.config/opencode` (except when the task is explicitly to edit that config, and
then back it up first); never write secrets into tracked files.

## Tier 3 — HIGH: stop and ask the user first

- Delete data, drop tables, `rm -rf`, force-push, rewrite history.
- Change global config, plugin version, model defaults, or permission rules.
- Remove or overwrite backups.
- Read, print, or transmit credentials, tokens, `.env` contents, key files.
- Deploy, publish, push to a remote that others consume, run a live payment.
- Send workspace data to an external service.
- Install or upgrade packages globally, or run anything as root.

Ask with one concrete question plus the exact command you intend to run.

## Always on

- Backup global config before editing: `cp -a <path> <path>.bak-$(date +%F-%H%M)`.
- Scan staged/touched files for secrets before reporting done
  (`api[_-]?key`, `secret`, `token`, `password`, `BEGIN .*PRIVATE KEY`).
- Do not echo secret values into chat, logs, or commits. Refer to them by name.
- Prefer explicit paths over recursive wildcards.
- If a permission prompt is denied, stop that path; do not rephrase to bypass it.
- Record destructive actions in the project `DECISIONS.md` with date and reason.

## Enforcement

Technical enforcement lives in OpenCode `permissions` / agent `permissions`
config, not in this text. This file states intent; the config is the boundary.
Tools denied in config cannot be re-enabled by an agent prompt.
