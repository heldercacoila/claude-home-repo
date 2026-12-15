---
name: home-repo
description: Create or maintain a home repo — a git repo at the root of a workspace folder that holds a project's AI directives, skills, plans and per-repository context, with the project's code repositories cloned inside it and ignored by it. Use when asked to set up, bootstrap or scaffold a home repo or AI workspace for a project, to add or drop a repository from one, or to refresh its repository map, context or practices.
---

# Home Repo

A home repo turns a folder of related repositories into one workspace Claude can work across.

- The root is its own git repo. It holds the directives, skills, plans and per-repository context.
- Each code repository is cloned into the root and listed in the root's `.gitignore`.
- [references/architecture.md](references/architecture.md) describes the result, and is copied into it as `docs/ai-architecture.md`.

Paths below are relative to this skill's folder, `${CLAUDE_SKILL_DIR}`: read `templates/x` as `${CLAUDE_SKILL_DIR}/templates/x`. Templates are in `templates/`. [templates/FILLING.md](templates/FILLING.md) says what replaces each `{{PLACEHOLDER}}`.

## Two modes

The mode decides where each repository's rules live, and how much of the AI setup the project's owners see.

| | Shared | Private |
| --- | --- | --- |
| When | The home repo is hosted by the same owner as the code repositories, and the team uses it. | The home repo is the operator's own, and the project's owners do not see it. |
| Repository rules | `<repo>/CLAUDE.md`, committed in that repository | `.claude/rules/<alias>.md` in the home repo, scoped with `paths: ["<folder>/**"]` |
| Inside each repository | The rules file | Nothing. A `CLAUDE.md` the owners keep is left as it is and still loads. |
| Commits and PRs in the repositories | May refer to plans and the workspace | Never mention plans, findings, skills or the home repo |

Everything else lives in the home repo in both modes: context, practices skills, plans and findings.

A path-scoped rule loads only when Claude reads or edits a file under its `paths`. Write its content in the rule file itself. An `@import` inside a rule is resolved when the session starts, so the imported file loads in every session, not only when its path matches.

## Choose the run

| The workspace root… | Run |
| --- | --- |
| has no `.claude/CLAUDE.md` | every phase |
| has one, and a repository is being added or dropped | phases 1, 2 (scope only), 3, 4, 5 and 6 for that repository, then the repository map, `repos.txt`, `.gitignore` and `docs/findings.md`. Dropping a repository also removes its `projects/<alias>/` and, in private mode, its `.claude/rules/<alias>.md`. |
| has one, and context or practices are stale | phases 4 and 6 for the repositories concerned |

The workspace root is the current directory unless the operator names another.

## Phase 1: Quick survey

Survey the root yourself, read-only, before asking anything.

- For each folder directly under the root, note: whether it is a git repo, its remote (with any credentials stripped), its current and default branch, and the date of its last commit.
- Get the main framework and version from the manifest (project files, `package.json`) without reading further.
- Look for problems:
  - a folder that is not a git repo;
  - a clone nested one folder too deep;
  - loose files at the root;
  - an existing `CLAUDE.md`, `AGENTS.md` or `.github/copilot-instructions.md` in a repository.

Show the operator one table, one row per folder.

## Phase 2: Interview

Ask with `AskUserQuestion`, at most 4 questions per call, with your recommendation first. Never fill in an answer for the operator. When an earlier conversation or memory already holds an answer, offer it as the recommended option instead of asking from scratch.

1. **Scope.** Assume every repository found is in scope, and ask only which to leave out. A question holds 4 options at most, so do not list one option per repository.
2. **Aliases.** Propose a short, role-based alias for each repository in scope, such as `backend`, `frontend`, `widget` or `agents`, and let the operator correct them. The aliases name the folders under `projects/` and, in private mode, the rule files.
3. **Missing repositories:** whether any needed repository is not cloned yet. If one is missing, recommend pausing until it is cloned.
4. **Hosting:** the owner and name of the home repo. Options: the same owner as the code repositories, the operator's personal account, another host, or local only.
5. **Mode.** Recommend shared when the hosting owner matches the code repositories' owner, and private otherwise. Explain the consequence in the question.
6. **Work intake:**
   - the tracker, if any, with its site URL and default project key;
   - whether tasks briefed in chat are handled too.
7. **Language** of the directives.
8. **Git authority.** Recommend: Claude commits and pushes only through `/commit` and `/create-pr`, PRs open as drafts, and the code host and tracker are read-only otherwise.
9. **Base branches:** where work starts in each repository. Compare each local checkout with that branch (`git rev-list --count <checkout>..origin/<base>`). If they differ, ask whether the base branch is healthy and whether to analyse it instead of the checkout, before phase 4.
10. **Baseline:** whether to build each repository and run its tests now, to record what already fails.
11. **Reporting:** how much Claude reports in chat after changing code. Options: questions and blockers only, or a concise summary.
12. **Code conventions:** rules the team wants in every repository beyond what the analysis will find, or none.
13. **MCP servers:** for example the tracker's, design files, browser checks, CI.

## Phase 3: Tidy the folder

Ask before each change.

- **A clone nested one folder too deep:** move it up with `mv <outer>/<repo> _move_<repo> && rmdir <outer> && mv _move_<repo> <repo>`.
  - If Windows answers `Device or resource busy`, an editor, file explorer or terminal holds the folder. Ask the operator to close it rather than ending processes.
- **A loose file at the root:** the operator decides whether it goes to `docs/`, into `.gitignore`, or stays.
- **A missing repository:** offer to clone it.

## Phase 4: Analyse each repository in parallel

Start one `general-purpose` subagent per repository in scope, all in one message. Give each:

- the repository's path and alias;
- whether it is a code repository;
- whether to run the baseline;
- the instruction to read and follow the brief at `${CLAUDE_SKILL_DIR}/references/repo-analysis.md`, written as an absolute path, rather than pasting it;
- the base branch to analyse, and any branch it must not read.

The agents only read and report; you write every file.

When all have reported:

1. Merge their open questions, drop duplicates, and ask them in as few `AskUserQuestion` rounds as possible.
2. Compare the integration sections. Settle in the context files which repository calls which, and raise any contradiction.

## Phase 5: Write the home repo

| Path | Source |
| --- | --- |
| `.claude/CLAUDE.md` | `templates/root-CLAUDE.md` |
| `.claude/settings.json` | `templates/settings.json`, with every credential file the agents reported in `permissions.deny` |
| `.claude/skills/<name>/SKILL.md` | `templates/skills/<name>/SKILL.md`, for `deliver`, `work-plan`, `write-directive`, `commit` and `create-pr` |
| `.mcp.json` | `templates/mcp.json` |
| `.gitignore` | `templates/gitignore` |
| `repos.txt` | `templates/repos.txt` |
| `setup.ps1`, `setup.sh` | `templates/setup.ps1`, `templates/setup.sh`, unchanged. They only clone what is missing. |
| `.gitattributes` | `templates/gitattributes` |
| `README.md` | `templates/README.md` |
| `docs/ai-architecture.md` | `references/architecture.md` |
| `docs/findings.md` | `templates/findings.md`, plus the baseline failures the agents reported |
| `docs/plans/.gitkeep` | empty |
| `projects/<alias>/context.md` | `templates/context.md`, from the agent's report and the answers |

Then write each repository's rules from the agent's proposed `CLAUDE.md`, filtered through the `write-directive` template skill:

- **Shared mode:**
  - Write `<repo>/CLAUDE.md`. If the repository already has one, merge into it and show the operator the merge.
  - Leave it uncommitted. Ask once, for all repositories, before writing inside them.
- **Private mode:**
  - Write the rules to `.claude/rules/<alias>.md` from `templates/path-rule.md`, scoped to the repository's folder.
  - Write nothing inside the repository. Its owners' `CLAUDE.md`, if any, loads alongside the rule.
  - Where the owners' file and the rule disagree, ask the operator which wins, and state the answer in the rule.

Remove every section, bullet or skill an answer ruled out. Translate prose into the chosen language; code, paths, commands and skill names stay in English. Merge rather than overwrite any file that already exists.

## Phase 6: Practices skills

Group the repositories in scope by stack and major version, such as Angular 5 and Angular 18. Each group gets its own practices skill, because practices for one version can break code written for another.

1. For each group, start one `general-purpose` subagent, all in one message. Give it:
   - the repositories in the group;
   - their exact versions;
   - the conventions section of each analysis report;
   - the instructions in [templates/skills/practices/SKILL.md](templates/skills/practices/SKILL.md) › How this file is made.
2. Write each result to `.claude/skills/<stack>-<major>-practices/SKILL.md`. Name it so its description loads it only for that stack and version.
3. Ask the operator about every conflict the agents report between current code and documented practice. Never resolve one yourself.

## Phase 7: Version and publish

1. Run `git init -b main` at the root. Check that `git status` shows no repository folder and no secret.
2. List the files to the operator and ask before the first commit, `chore: set up home repo`.
3. Pushing publishes the repo. Ask, naming the owner, the name and the visibility (private unless the operator says otherwise). Only then run `gh repo create <owner>/<name> --private --source . --push`.

## Hand-off

Finish with:

- the files worth reviewing, `.claude/CLAUDE.md` first;
- any question still open;
- a note that Claude Code loads no project directives in a folder it has not been told to trust, so each person accepts the trust prompt at the workspace root on first start;
- one line on use: start Claude Code at the workspace root. Teammates clone the home repo, then run `setup.ps1` or `setup.sh`.
