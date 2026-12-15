---
name: work-plan
description: Create and keep up to date the plan file of a ticket or briefed task in docs/plans/, and the {{TRACKER}} note posted once a plan is approved. Use while planning with the deliver skill, when a step changes status, when the operator answers an open point, or when asked to write or revise a plan.
---

# Work Plan

## Where

The plan lives in `docs/plans/` at the workspace root, one file per piece of work, kept after the work is done:

- **Ticket:** `<KEY>-<kebab-title>.md`.
- The plan is written on the work's branch of the workspace root, never on `main` (see the deliver skill, stage 0).
- **Brief:** `<yyyy-mm-dd>-<kebab-title>.md`.

## Shape

```markdown
# <title>

Source: <ticket link, or "brief, <date>">

## Goal
<one or two sentences>

## Outcomes
1. <checkable outcome — a ticket's acceptance criteria keep their numbering>

## Open points
| # | Point | Resolution |
| --- | --- | --- |

## Unstated behaviour
- <behaviour> — <handling>

## Steps
### Step 1 — <concern> · <status>
Outcomes: 1, 3
- **<what changes>** — `<path from workspace root>` · New | Changed
  - <the change; for a test file, each case as condition → result>
  - Why: <only for changed files, one sentence>
```

## Rules

- Status is one of `Not started`, `In progress`, `Awaiting review` or `Approved`. Update it as soon as it changes.
- Add an answer to `Open points` the moment the operator gives it, and rewrite every part of the plan it affects. Elsewhere, refer to it as `Open point #n`.
- Introduce a code element with its language and kind the first time a step mentions it, such as `C# interface IMailSender`.
- Every bullet must make sense alone. Repeat names instead of writing "it" or "same as above".
- When the last step is approved, check that every decision the workspace's `CLAUDE.md` asks to record has been recorded.

## {{TRACKER}} note

Only for tickets, once the plan is approved:

- Post one comment that a non-developer can read, with no file or code names. It covers:
  - the decisions that change or complete the ticket;
  - the criteria dropped or deferred;
  - the handling of unstated behaviour;
  - the assumptions made.
- Store the comment's ID in the plan.
- Never edit a posted comment. For later changes, post a short follow-up listing only what changed, and store its ID too.
