---
name: git-workflow
description: "Git and GitHub workflow: branch naming, commit hygiene, PR preparation, review, and safe history handling. Use when committing, branching, preparing a pull request, or reviewing a diff before merge."
---

# Git workflow

## Before you commit

1. `git status --short` and `git diff` — read what you are about to commit. If
   the repo is under version control, never claim a change exists without this.
2. Separate the commit into one logical change. Unrelated cleanup goes in its own
   commit or not at all.
3. Check the diff for secrets: `.env`, tokens, keys, credentials, large binaries.
4. Run the narrowest test that covers the change. Commits without a run are
   allowed only if you say so explicitly.

## Branch names

`<type>/<short-slug>` where type is `feat`, `fix`, `chore`, `refactor`, `test`,
`docs`, `perf`, `build`, or `ci`.

Examples: `fix/login-timeout`, `feat/invoice-export`, `chore/bump-deps`.

Never commit directly to `main` on a repo you did not create for this task.
Detached HEAD: stop and branch before writing.

## Commit messages

Conventional Commits, imperative mood, subject under 72 characters:

```
<type>(<scope>): <what changed>

Why it changed, if not obvious. Wrap at 72.
Refs: #123
```

Rules:
- Subject says *what*, body says *why*. Never "fix stuff", "update code", "wip".
- One type per commit. `fix(api): reject negative quantity`.
- Do not put ticket numbers only in the subject; they belong in `Refs:`.
- No AI attribution lines, no emoji unless the repo already uses them.

## Pull request preparation

Produce a PR body with these sections, short facts only:

```
## What
One paragraph, past tense.

## Why
The problem, linked to the issue.

## How
Approach in 2-4 bullets; note alternatives rejected and why.

## Verification
- `command` → result
- Manual check: what you clicked and what you saw

## Risk
What could break, and how to roll back.
```

Checklist before requesting review: rebased on target, tests green, no debug
leftovers (`console.log`, `pdb`, `TODO` without owner), no unrelated files,
migration ordering verified.

## Using `gh`

`gh` is installed on this host; authenticate once with `gh auth login` before any
remote operation.

- `gh pr create --title ... --body-file <path>` — body comes from a file, not a
  heredoc, so the formatting survives.
- `gh pr view <n> --json files,statusCheckRollup` — check CI before reporting.
- `gh pr diff <n>` — review locally, do not trust the summary.
- Never `gh pr merge` without explicit instruction.
- If a command fails with an auth error, report it; do not retry with different
  flags hoping for a pass.

## Reviewing a diff

Order matters: correctness → security → tests → style.

1. Read the whole diff first without commenting.
2. For each finding: file, line, what breaks, concrete fix.
3. Verify claims you are unsure about by opening the file at that revision.
4. Approve only when the verification section of the PR is backed by a command
   that actually ran.

## History safety

- `git reset --hard`, `git push --force`, and `git rebase` on shared branches
  need explicit authorization. Force-push with `--force-with-lease` if asked.
- Never rewrite commits that another person has based work on.
- Recover, do not discard: `git reflog` and `git stash list` first.
