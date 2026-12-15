# {{PROJECT_NAME}} workspace

## Repository map

Each folder below is a separate git repository cloned into this workspace. Run git for code inside its folder. Git at the root only covers the workspace's own files. See [docs/ai-architecture.md](../docs/ai-architecture.md).

| Folder | Alias | Remote | Stack | Purpose | Work starts from |
| --- | --- | --- | --- | --- | --- |
{{REPO_MAP_ROWS}}

{{IGNORED_REPOS_LINE}}

- Read `projects/<alias>/context.md` before planning a change in a repository or explaining how it behaves.
- `docs/plans/` keeps one plan per piece of work. Open only the plan of the current work unless the operator points you to another.

## Workspace mode: {{MODE}}

{{MODE_RULES}}

## Taking on work

- A ticket, or a feature, fix or change briefed in chat, goes through the [deliver](skills/deliver/SKILL.md) skill. A question, an investigation, or a single edit the operator dictates does not.
- Every new piece of work gets its own branch in the workspace root and in each repository it changes, before the first change, as stage 0 of the `deliver` skill says. Never write a plan or change files on the base branch.
- Do not build, test, lint or review code that is not part of a planned step unless the operator asks.
- {{GIT_AUTHORITY}}

## External systems

- {{CODE_HOST_RULES}}
- {{TRACKER_RULES}}

## When something is unclear

- If a requirement allows two readings, or depends on something nobody stated, stop and ask. Do not settle it yourself.
- Gather facts first, from the brief or ticket, the project context, directives and code, so the question can offer 2–4 concrete answers through `AskUserQuestion`. The current code is evidence of today's behaviour, not of what is wanted.

## Decisions that outlive the change

- Get the operator's agreement before changing a public API, a format another system consumes, or a database schema.
- When the work exposes a gap or error in a directive or skill (a missing rule, a wrong command, a step that did not fit), fix it with the [write-directive](skills/write-directive/SKILL.md) skill on the work's branch, so it goes in the same pull request. Tell the operator what changed.
- When you pick between reasonable options and later work should repeat the pick, record it with the [write-directive](skills/write-directive/SKILL.md) skill, in the same step as the code. Picks that stay inside one function do not count.

## Staying in scope

- Change only the files the work needs. No drive-by renames, reformatting or reordering.
- If you notice a real defect outside the work, such as a bug or security gap that needs effort to fix or assess, add it to [docs/findings.md](../docs/findings.md) under its repository, unless it is already there. Do not fix it and do not go looking for more.

## Reporting

{{REPORTING_RULES}}

{{CODE_CONVENTIONS_SECTION}}
