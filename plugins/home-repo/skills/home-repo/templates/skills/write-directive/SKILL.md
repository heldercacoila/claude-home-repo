---
name: write-directive
description: Add, change or prune instructions for Claude — a CLAUDE.md, a skill's SKILL.md or its description — or record a design decision so later work follows it. Use when the operator asks to add a rule, adjust a directive or skill, or when a decision needs recording.
---

# Write Directive

Every line in a directive is paid for in context each time it loads. A line earns its place only if Claude would act differently without it.

## 1. Pin down what and where

- You need the guidance itself. If the operator gave none, ask.
- For a design decision, the guidance is the choice and its reason.
- Decide the destination by how often the guidance matters while that file is loaded:

| The guidance matters… | Destination |
| --- | --- |
| in almost every task in the workspace | `.claude/CLAUDE.md` |
| in almost every task in one repository | that repository's rules: its `CLAUDE.md` in shared mode, `.claude/rules/<alias>.md` in private mode, as the workspace's `CLAUDE.md` states |
| during one kind of task | the skill for that task, or a new one |
| for one piece of code | a comment beside that code |

- If the operator named a file and the guidance belongs elsewhere, say where, and why, before writing.
- Leave directive files the workspace marks as owned by someone else untouched, and ask where the guidance should go instead.
- Write a path-scoped rule's content in the rule file itself. An `@import` inside it loads the imported file in every session.

## 2. Filter

Drop anything Claude does unprompted: reading before editing, following local style, testing what it changed, sensible naming, guarding inputs.

Keep:
- choices the code leaves open;
- facts the code cannot reveal;
- deliberate exceptions to normal behaviour;
- exact commands and their order;
- locations that names do not give away.

When something can be found in the repo but only after several reads, keep it.

## 3. Sharpen

Each rule needs:

- **a trigger**, saying when it applies;
- **a check**, so someone reading a diff can tell whether it was followed;
- **a reason**, only when the reason changes how edge cases are judged.

Vague guidance turns into questions for the operator, asked together, not into invented specifics.

## 4. Write

- Write imperatives, one rule per bullet.
- Use numbers rather than adjectives where a number exists.
- Add at most one example, and only when the rule cannot be stated without it.
- Place the rule under the heading where a reader would look for it. Add a heading only if none fits.
- In a skill, update the `description` when the scope changes. The description only decides when the skill loads: what it is for, then `Use when` with the tasks and terms that should trigger it.
  - For a skill run only by command, write `Use when the operator runs /<name>`.

## 5. Re-read

Read the whole file again. Flag lines that are now redundant, contradictory, or repeat a parent directive. Propose removing them separately, and wait for approval.
