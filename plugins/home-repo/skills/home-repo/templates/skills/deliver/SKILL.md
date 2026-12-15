---
name: deliver
description: Take a piece of development work from intake to reviewed steps — a {{TRACKER}} ticket or a feature, fix or change briefed in chat. Use when starting or resuming such work, when planning it, when building or checking one of its steps, or when deciding which tests a change needs.
---

# Deliver

The work moves through five stages. The plan is a file kept by the [work-plan](../work-plan/SKILL.md) skill, so every stage leaves a trace there.

## 0. Branch first

Before the first change of a new piece of work, the plan file included, create its branch:

- **In the workspace root:** branch from `main`, named as the work branch below, and keep the plan and every other workspace change for this work on it. Check: `git branch --show-current` at the root is not `main` when the plan is written.
- **In each repository:** create the branch from its base (see [Branches](#branches)) before that repository's first change.
- This holds however the work starts: a ticket, a brief in chat, or a conversation that turns into a task. When you notice changes already made on a base branch, move them to the new branch before going on and tell the operator.

## 1. Frame

- **From a ticket:** fetch it from {{TRACKER}}, with its parent, links, comments and attachments. Its acceptance criteria are the finish line.
- **From a brief:** write down the goal, the repositories involved and a numbered list of outcomes, each one checkable. The operator confirms them in stage 2.
- Read `projects/<alias>/context.md` of every repository involved.
- Raise every ambiguity before planning, as the workspace's `CLAUDE.md` asks.

## 2. Plan

- Cut the work into **steps**. Each step has one concern and leaves the system working. Order them:
  1. contract or failing acceptance test;
  2. backend;
  3. frontend.
- List behaviour the change implies but nobody stated, such as error paths, permissions, existing data or environments. Propose a handling for each.
- For each step, name the tests it adds and what each one proves. Use the [table below](#tests). If a step skips a test type its repository normally uses for that kind of change, ask first.
- Put the open points to the operator with `AskUserQuestion`, 2–4 options each, your pick first.
  - You may settle a point yourself, marking it `Settled by Claude` in the plan, when:
    - the codebase already answers it;
    - it only affects internals that no user, contract or schema sees;
    - or the alternatives have clear drawbacks.
- Start building only after the operator approves the plan.

## 3. Build

- Implement one step.
- In the final step, before running tests, get an independent review. Start one fresh `general-purpose` subagent per repository changed, in parallel. Give each only the repository path and the instruction to run `/code-review` and return all findings. Fix what they find.
  - Do not use a fork, and do not pass on the plan. A reviewer who shares your context shares your blind spots.

## 4. Check

- **It runs:** each touched repository builds. The tests the step added or changed pass, and so do the existing test files for the code it changed. Run nothing wider unless asked. Each repository's `CLAUDE.md` holds the commands.
- **It is what was asked:** the step meets the outcomes the plan gave it.
- **It is how we build:** the diff follows the workspace's and the repository's `CLAUDE.md`.

A step with a failing build, a failing test, or a type error in a file it touched is not ready.

## 5. Hand over

- When the last step is approved, before calling the work done, review what the work made outdated and update it on the same branch:
  - `projects/<alias>/context.md` (purpose, connections, environments, open questions now answered);
  - the repositories' `CLAUDE.md` and the workspace's `.claude/CLAUDE.md` (commands, layout, base branches, rules);
  - `README.md` files, skills (including the tests table above), `repos.txt` and `docs/findings.md` (entries fixed or found).

  List what you updated. When unsure whether a file should change, ask the operator with `AskUserQuestion` instead of deciding.
- Mark the step `Awaiting review` and stop.
- Start the next step after the operator approves.
- Requests after plan approval are handled outside the plan; the plan gets no new steps.

## Branches

- Name a ticket branch `<KEY>-<short-summary>`. Name a brief branch `feature/…`, `fix/…` or `chore/…`.
- Start each branch from:
{{BASE_BRANCH_LIST}}
- Use one branch and one pull request per repository changed.
- Once a pull request exists, update the branch by merging its base into it, never by rebasing.

## Tests

{{TEST_TABLE}}

When a change alters how a kind of test runs (configuration, environment keys, feature flags), update this table and the repository's `CLAUDE.md` before running it.
