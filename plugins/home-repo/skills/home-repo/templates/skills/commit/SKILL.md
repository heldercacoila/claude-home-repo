---
name: commit
description: Commit pending work in the workspace and its repositories. Use when the operator runs /commit.
disable-model-invocation: true
---

# Commit

## Scope

- The workspace root and each repository are separate git repos. Check `git status` in each repository in scope and at the root. Commit every one that has changes, separately.
- If the work has a plan in `docs/plans/` whose last step is `Awaiting review`, committing approves that step:
  - mark the step `Approved`;
  - do the decision check from the [work-plan](../work-plan/SKILL.md) skill;
  - include the plan in the root's commit.

## Before committing

- Read the full diff, staged and unstaged. If nothing changed, say so and stop.
- If some changes are staged and others are not, ask which to commit.
- Add files by name. If the changes mix unrelated concerns, suggest one commit per concern.
- Keep secrets out: `.env*`, keys and certificates, and configuration files holding real credentials. If the operator insists on one, warn and get confirmation.

## Message

- {{COMMIT_STYLE}}
- A ticket branch puts the key first: `<KEY>: <imperative summary>`.
- Keep the subject to 72 characters or fewer.
- The body is optional, up to 3 lines: why the change was made, not what the diff shows.

## Private mode

When the workspace's `CLAUDE.md` says the mode is private, commits in the code repositories must not reveal the workspace: no references to plans, findings, skills, Claude or the home repo in messages.

## After

- If a hook rejects the commit, fix the cause and commit again. Do not amend and do not skip hooks.
- If the branch has an open pull request (`gh pr view --json state,body`), bring its description up to date as the [create-pr](../create-pr/SKILL.md) skill describes.
